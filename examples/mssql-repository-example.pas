unit MssqlRepositoryExample;

{
  Örnek: FireDAC + Microsoft SQL Server ile repository deseni.
  Gösterilenler:
    - Parametreli sorgular (SQL injection koruması)
    - OUTPUT INSERTED.id ile yeni anahtar alma (Open, ExecSQL değil!)
    - MERGE WITH (HOLDLOCK) ile yarış-güvenli upsert
    - OFFSET/FETCH ile sayfalama
    - EFDDBEngineException.Kind ile hata eşleme
  SQL desenlerinin ayrıntısı: mssql-database skill'i.
}

interface

uses
  System.SysUtils,
  System.Generics.Collections,
  FireDAC.Comp.Client,
  FireDAC.Stan.Error;

type
  ECustomerRepositoryException = class(Exception);
  EDuplicateCustomerException = class(ECustomerRepositoryException);

  TCustomerRecord = record
    Id: Integer;
    Cpf: string;
    Name: string;
    Email: string;
  end;

  ICustomerRepository = interface
    ['{5B8E0E51-2F0C-4C57-9A4B-7D8B1D6C9E42}']
    function Insert(const ACustomer: TCustomerRecord): Integer;
    procedure Upsert(const ACustomer: TCustomerRecord);
    function FindPage(APageIndex, APageSize: Integer): TList<TCustomerRecord>;
  end;

  TMssqlCustomerRepository = class(TInterfacedObject, ICustomerRepository)
  private
    FConnection: TFDConnection;   //Sahibi dışarısı — sadece referans
    function CreateQuery: TFDQuery;
  public
    constructor Create(AConnection: TFDConnection);
    function Insert(const ACustomer: TCustomerRecord): Integer;
    procedure Upsert(const ACustomer: TCustomerRecord);
    function FindPage(APageIndex, APageSize: Integer): TList<TCustomerRecord>;
  end;

implementation

{ TMssqlCustomerRepository }

constructor TMssqlCustomerRepository.Create(AConnection: TFDConnection);
begin
  inherited Create;
  if not Assigned(AConnection) then
    raise EArgumentNilException.Create('AConnection nil olamaz');
  FConnection := AConnection;
end;

function TMssqlCustomerRepository.CreateQuery: TFDQuery;
begin
  Result := TFDQuery.Create(nil);
  Result.Connection := FConnection;
end;

function TMssqlCustomerRepository.Insert(
  const ACustomer: TCustomerRecord): Integer;
var
  LQuery: TFDQuery;
begin
  LQuery := CreateQuery;
  try
    LQuery.SQL.Text :=
      'INSERT INTO customers (cpf, name, email) ' +
      'OUTPUT INSERTED.id ' +
      'VALUES (:cpf, :name, :email)';
    LQuery.ParamByName('cpf').AsString := ACustomer.Cpf;
    LQuery.ParamByName('name').AsString := ACustomer.Name;
    LQuery.ParamByName('email').AsString := ACustomer.Email;
    try
      //OUTPUT satır döndürür — Open kullanılır, ExecSQL değeri kaybeder
      LQuery.Open;
      Result := LQuery.FieldByName('id').AsInteger;
    except
      on E: EFDDBEngineException do
      begin
        if E.Kind = ekUKViolated then
          raise EDuplicateCustomerException.CreateFmt(
            'CPF zaten kayıtlı: %s', [ACustomer.Cpf]);
        raise;
      end;
    end;
  finally
    LQuery.Free;
  end;
end;

procedure TMssqlCustomerRepository.Upsert(const ACustomer: TCustomerRecord);
var
  LQuery: TFDQuery;
begin
  LQuery := CreateQuery;
  try
    //HOLDLOCK olmadan MERGE eşzamanlılıkta duplicate-key üretebilir
    LQuery.SQL.Text :=
      'MERGE customers WITH (HOLDLOCK) AS t ' +
      'USING (SELECT :cpf AS cpf, :name AS name, :email AS email) AS s ' +
      '  ON t.cpf = s.cpf ' +
      'WHEN MATCHED THEN UPDATE SET name = s.name, email = s.email ' +
      'WHEN NOT MATCHED THEN INSERT (cpf, name, email) ' +
      '  VALUES (s.cpf, s.name, s.email);';
    LQuery.ParamByName('cpf').AsString := ACustomer.Cpf;
    LQuery.ParamByName('name').AsString := ACustomer.Name;
    LQuery.ParamByName('email').AsString := ACustomer.Email;
    LQuery.ExecSQL;   //OUTPUT yok — satır dönmüyor, ExecSQL doğru
  finally
    LQuery.Free;
  end;
end;

function TMssqlCustomerRepository.FindPage(
  APageIndex, APageSize: Integer): TList<TCustomerRecord>;
var
  LQuery: TFDQuery;
  LItem: TCustomerRecord;
begin
  if (APageIndex < 0) or (APageSize <= 0) then
    raise EArgumentOutOfRangeException.Create(
      'Sayfa parametreleri geçersiz');

  Result := TList<TCustomerRecord>.Create;
  try
    LQuery := CreateQuery;
    try
      //OFFSET/FETCH, ORDER BY olmadan sözdizimi hatasıdır
      LQuery.SQL.Text :=
        'SELECT id, cpf, name, email FROM customers ' +
        'ORDER BY name, id ' +
        'OFFSET :offset ROWS FETCH NEXT :pageSize ROWS ONLY';
      LQuery.ParamByName('offset').AsInteger := APageIndex * APageSize;
      LQuery.ParamByName('pageSize').AsInteger := APageSize;
      LQuery.Open;
      while not LQuery.Eof do
      begin
        LItem.Id := LQuery.FieldByName('id').AsInteger;
        LItem.Cpf := LQuery.FieldByName('cpf').AsString;
        LItem.Name := LQuery.FieldByName('name').AsString;
        LItem.Email := LQuery.FieldByName('email').AsString;
        Result.Add(LItem);
        LQuery.Next;
      end;
    finally
      LQuery.Free;
    end;
  except
    Result.Free;
    raise;
  end;
end;

end.
