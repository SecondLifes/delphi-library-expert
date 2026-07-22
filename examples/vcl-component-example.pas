unit VclComponentExample;

{
  Örnek: Basit ama sözleşmeye tam uyan bir non-visual VCL bileşeni.
  Gösterilenler:
    - TComponent sahiplik modeli ve alt nesne yaşam döngüsü
    - FreeNotification / Notification çifti (asılı pointer koruması)
    - default direktifi ↔ constructor değeri uyumu
    - csDesigning / csLoading korumaları ve Loaded override
    - Protected virtual DoXxx üzerinden event tetikleme
  Kayıt (Register) kodu ayrı bir design-time unit'e aittir; bkz.
  vcl-component-architecture/references/design-time-integration.md
}

interface

uses
  System.SysUtils,
  System.Classes,
  Vcl.ExtCtrls,
  Data.DB;

type
  ///<summary>Bir TDataSource'u izleyip belirli aralıkla durum bildiren örnek bileşen.</summary>
  TDataSourceMonitor = class(TComponent)
  private
    const
      DEFAULT_INTERVAL_MS = 1000;
  private
    FTimer: TTimer;                 //Sahibi biziz (Owner=nil), destructor'da Free
    FDataSource: TDataSource;       //Sahibi biz DEĞİLİZ — Notification şart
    FActive: Boolean;
    FInterval: Integer;
    FOnStateReport: TNotifyEvent;
    procedure SetDataSource(const AValue: TDataSource);
    procedure SetActive(AValue: Boolean);
    procedure SetInterval(AValue: Integer);
    procedure HandleTimer(Sender: TObject);
    procedure UpdateTimerState;
  protected
    procedure Notification(AComponent: TComponent;
      Operation: TOperation); override;
    procedure Loaded; override;
    ///<summary>Event tetikleyici — türetilen sınıflar davranışı override edebilir.</summary>
    procedure DoStateReport; virtual;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
  published
    property DataSource: TDataSource read FDataSource write SetDataSource;
    property Active: Boolean read FActive write SetActive default False;
    property Interval: Integer read FInterval write SetInterval
      default DEFAULT_INTERVAL_MS;
    property OnStateReport: TNotifyEvent
      read FOnStateReport write FOnStateReport;
  end;

implementation

{ TDataSourceMonitor }

constructor TDataSourceMonitor.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  //default direktifiyle aynı değerler — DFM streaming sözleşmesi
  FActive := False;
  FInterval := DEFAULT_INTERVAL_MS;
  FTimer := TTimer.Create(nil);
  FTimer.Enabled := False;
  FTimer.Interval := FInterval;
  FTimer.OnTimer := HandleTimer;
end;

destructor TDataSourceMonitor.Destroy;
begin
  FTimer.Free;
  inherited Destroy;
end;

procedure TDataSourceMonitor.SetDataSource(const AValue: TDataSource);
begin
  if FDataSource = AValue then
    Exit;
  if Assigned(FDataSource) then
    FDataSource.RemoveFreeNotification(Self);
  FDataSource := AValue;
  if Assigned(FDataSource) then
    FDataSource.FreeNotification(Self);
end;

procedure TDataSourceMonitor.Notification(AComponent: TComponent;
  Operation: TOperation);
begin
  inherited Notification(AComponent, Operation);
  //Bağlı bileşen başka bir yerde serbest bırakılırsa alanı temizle
  if (Operation = opRemove) and (AComponent = FDataSource) then
    FDataSource := nil;
end;

procedure TDataSourceMonitor.SetActive(AValue: Boolean);
begin
  if FActive = AValue then
    Exit;
  FActive := AValue;
  if csLoading in ComponentState then
    Exit;   //tüm özellikler yüklendiğinde Loaded devreye girer
  UpdateTimerState;
end;

procedure TDataSourceMonitor.SetInterval(AValue: Integer);
begin
  if AValue <= 0 then
    raise EArgumentOutOfRangeException.Create(
      'Interval pozitif bir milisaniye değeri olmalıdır');
  FInterval := AValue;
  FTimer.Interval := FInterval;
end;

procedure TDataSourceMonitor.Loaded;
begin
  inherited Loaded;
  //DFM'den gelen Active/Interval artık tutarlı — şimdi uygula
  UpdateTimerState;
end;

procedure TDataSourceMonitor.UpdateTimerState;
begin
  //Tasarım zamanında gerçek izleme çalıştırılmaz
  if csDesigning in ComponentState then
    Exit;
  FTimer.Enabled := FActive;
end;

procedure TDataSourceMonitor.HandleTimer(Sender: TObject);
begin
  if csDestroying in ComponentState then
    Exit;
  DoStateReport;
end;

procedure TDataSourceMonitor.DoStateReport;
begin
  if Assigned(FOnStateReport) then
    FOnStateReport(Self);
end;

end.
