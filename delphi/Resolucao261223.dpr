program Resolucao261223;

{$APPTYPE CONSOLE}

{$R *.res}

uses
  System.SysUtils;

type
  TSituacaoNota = (snAberta, snTransmitida, snCancelada, snRejeitada);

function ContarMudancas(const Historico: TArray<TSituacaoNota>): Integer;
begin
  Result := 0;
  for var I := 1 to High(Historico) do
    if Historico[I] <> Historico[I - 1] then
      Inc(Result);
end;

begin
  try
    Assert(ContarMudancas([snAberta, snAberta, snTransmitida, snCancelada]) = 2);
    Assert(ContarMudancas([snAberta, snRejeitada, snAberta, snTransmitida]) = 3);
    Assert(ContarMudancas([snTransmitida, snTransmitida]) = 0);
    Assert(ContarMudancas([snAberta]) = 0);
    Assert(ContarMudancas([]) = 0);
    Assert(ContarMudancas([snAberta, snTransmitida]) = 1);
    Assert(ContarMudancas([snAberta, snAberta, snAberta, snTransmitida]) = 1);
    Assert(ContarMudancas([snAberta, snRejeitada, snRejeitada, snRejeitada]) = 1);
    Assert(ContarMudancas([snAberta, snRejeitada, snAberta, snRejeitada]) = 3);
    Assert(ContarMudancas([snAberta, snAberta, snRejeitada, snRejeitada, snAberta, snAberta]) = 2);
  except
    on E: Exception do
      Writeln(E.ClassName, ': ', E.Message);
  end;
end.
