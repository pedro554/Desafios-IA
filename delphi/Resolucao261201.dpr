program Resolucao261201;

{$APPTYPE CONSOLE}

{$R *.res}

uses
  System.SysUtils,
  Generics.Collections,
  System.Math,
  System.Generics.Defaults;

type
  TDependencia = record
    Anterior: Integer;
    Posterior: Integer;
    class function Add(Anterior, Posterior: Integer): TDependencia; static;
  end;

function PodeExecutarMigracoes(N: Integer; const Dependencias: array of TDependencia): Boolean;
var
  Dependencia: TDependencia;
  Pendentes: TArray<Integer>;
  Fila: TQueue<Integer>;
  Atual: Integer;
  Processadas: Integer;
begin
  if Length(Dependencias) <= 0 then
    Exit(True);

  SetLength(Pendentes, N);

  for Dependencia in Dependencias do
    Inc(Pendentes[Dependencia.Posterior]);

  Fila := TQueue<Integer>.Create;
  try
    for var I := 0 to N - 1 do
      if Pendentes[I] = 0 then
        Fila.Enqueue(I);

    Processadas := 0;

    while Fila.Count > 0 do
    begin
      Atual := Fila.Dequeue;
      Inc(Processadas);

      for Dependencia in Dependencias do
        if Dependencia.Anterior = Atual then
        begin
          Dec(Pendentes[Dependencia.Posterior]);
          if Pendentes[Dependencia.Posterior] = 0 then
            Fila.Enqueue(Dependencia.Posterior);
        end;
    end;

    Result := Processadas = N;
  finally
    Fila.Free;
  end;
end;

{ TDependencia }

class function TDependencia.Add(Anterior, Posterior: Integer): TDependencia;
begin
  Result.Anterior := Anterior;
  Result.Posterior := Posterior;
end;

begin
  try
    Writeln(
      PodeExecutarMigracoes(4,
        [TDependencia.Add(0, 2),
          TDependencia.Add(1, 2),
          TDependencia.Add(2, 3)]
      )
    ); // True

    Writeln(
      PodeExecutarMigracoes(3,
        [TDependencia.Add(0, 1),
          TDependencia.Add(1, 2),
          TDependencia.Add(2, 0)]
      )
    ); // False

    Writeln(
      PodeExecutarMigracoes(5,
        [TDependencia.Add(0, 1),
          TDependencia.Add(2, 3),
          TDependencia.Add(3, 2)]
      )
    ); // False

    Writeln(PodeExecutarMigracoes(0, [])); // True

    Writeln(PodeExecutarMigracoes(3, [])); // True

    Writeln(PodeExecutarMigracoes(1, [TDependencia.Add(0, 0)])); // False

    Writeln(
      PodeExecutarMigracoes(2,
        [TDependencia.Add(1, 0),
          TDependencia.Add(1, 0)]
      )
    ); // True

    Readln;
  except
    on E: Exception do
      Writeln(E.ClassName, ': ', E.Message);
  end;
end.

{
function PodeExecutarMigracoesOtimizado(N: Integer;
  const Dependencias: array of TDependencia): Boolean;
var
  Pendentes: TArray<Integer>;
  PrimeiraDependencia: TArray<Integer>;
  ProximaDependencia: TArray<Integer>;
  Fila: TQueue<Integer>;
  I, Anterior, Posterior, Atual, Indice, Processadas: Integer;
begin
  if Length(Dependencias) = 0 then
    Exit(True);

  SetLength(Pendentes, N);
  SetLength(PrimeiraDependencia, N);
  SetLength(ProximaDependencia, Length(Dependencias));

  // Guardamos os índices somados de 1 para reservar o zero
  // como indicador de que não há mais dependências.
  for I := 0 to High(Dependencias) do
  begin
    Anterior := Dependencias[I].Anterior;
    Posterior := Dependencias[I].Posterior;

    Inc(Pendentes[Posterior]);

    ProximaDependencia[I] := PrimeiraDependencia[Anterior];
    PrimeiraDependencia[Anterior] := I + 1;
  end;

  Fila := TQueue<Integer>.Create;
  try
    for I := 0 to N - 1 do
      if Pendentes[I] = 0 then
        Fila.Enqueue(I);

    Processadas := 0;

    while Fila.Count > 0 do
    begin
      Atual := Fila.Dequeue;
      Inc(Processadas);

      Indice := PrimeiraDependencia[Atual];
      while Indice <> 0 do
      begin
        I := Indice - 1;
        Posterior := Dependencias[I].Posterior;

        Dec(Pendentes[Posterior]);
        if Pendentes[Posterior] = 0 then
          Fila.Enqueue(Posterior);

        Indice := ProximaDependencia[I];
      end;
    end;

    Result := Processadas = N;
  finally
    Fila.Free;
  end;
end;
}

