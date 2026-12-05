program Resolucao261204;

{$APPTYPE CONSOLE}

{$R *.res}

uses
  System.SysUtils;

function PesoValido(Pesos: TArray<Integer>; Dias: Integer; ValTestado: Int64): Boolean;
var
  Peso: Int64;
begin
  Result := True;
  
  var R: Int64 := 0;
  var D: Int64 := 1;

  for Peso in Pesos do
  begin
    R := R + Peso;
    if R > ValTestado then
    begin
      R := Peso;
      Inc(D);
    end;

    if D > Dias then
      Exit(False);
  end;
end;

function MenorCargaMaxima(const Pesos: TArray<Integer>; Dias: Integer): Int64;
var
  Peso, Meio, Maior, Menor: Int64;
begin
  Maior := 0;
  Menor := 0;
  
  for Peso in Pesos do
  begin
    Maior := Maior + Peso;
    if Peso > Menor then
      Menor := Peso;
  end;

  Result := Maior;
  
  while Menor <= Maior do
  begin
    Meio := Trunc((Menor + Maior) / 2);
    if PesoValido(Pesos, Dias, Meio) then
    begin
      Result := Meio;
      Maior := Meio - 1;
    end
    else
      Menor := Meio + 1;
  end;
end;

begin
  try
    Assert(MenorCargaMaxima([7, 2, 5, 10, 8], 2) = 18);
    Assert(MenorCargaMaxima([2, 8, 2, 8, 2], 3) = 10);
    Assert(MenorCargaMaxima([5, 5, 5], 2) = 10);
    Assert(MenorCargaMaxima([9], 1) = 9);
    Assert(MenorCargaMaxima([3, 1, 4, 2], 1) = 10);
    Assert(MenorCargaMaxima([4, 1, 7, 2], 4) = 7);
    Assert(MenorCargaMaxima([6, 2, 4], 5) = 6);
    Assert(MenorCargaMaxima([1, 1, 1, 1], 4) = 1);
    Assert(MenorCargaMaxima([1, 2, 3, 20], 2) = 20);
    Assert(MenorCargaMaxima([1, 2, 3, 4, 5, 6, 7, 8, 9, 10], 5) = 15);
    Assert(MenorCargaMaxima([9, 9, 1, 1], 2) = 11);
    Assert(MenorCargaMaxima([9, 1, 9, 1], 2) = 10);
    Assert(MenorCargaMaxima([1500000000, 1500000000], 1) = 3000000000);
    Readln;
  except
    on E: Exception do
      Writeln(E.ClassName, ': ', E.Message);
  end;
end.
