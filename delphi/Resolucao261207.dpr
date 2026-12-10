program Resolucao261207;

{$APPTYPE CONSOLE}

{$R *.res}

uses
  System.SysUtils,
  Generics.Collections,
  Generics.Defaults,
  System.Math;

type
  TServico = record
    Inicio: Integer;
    Fim: Integer;
    ValorCentavos: Integer;
    class function Adicionar(AIni, AFim, AVal: Integer): TServico; static;
  end;

function BuscaBinaria(const AServicos: TArray<TServico>; AIndiceAtual: Integer): Integer;
begin
  var Esquerda := 0;
  var Direita := AIndiceAtual - 1;
  var InicioAtual := AServicos[AIndiceAtual].Inicio;
  Result := -1;

  while Esquerda <= Direita do
  begin
    var Meio := Esquerda + (Direita - Esquerda) div 2;

    if AServicos[Meio].Fim <= InicioAtual then
    begin
      Result := Meio;
      Esquerda := Meio + 1;
    end
    else
      Direita := Meio - 1;
  end;
end;

function MaiorFaturamento(AServicos: TArray<TServico>): Int64;
begin
  if Length(AServicos) = 0 then
    Exit(0);

  // ordena todas as tarefas pelo tempo de término
  TArray.Sort<TServico>(AServicos,
    TComparer<TServico>.Construct(
    function(const A, B: TServico): Integer
    begin
      Result := CompareValue(A.Fim, B.Fim);
    end)
  );

  var MelhorAte: TArray<Int64>;
  SetLength(MelhorAte, Length(AServicos));
  
  for var I := 0 to High(AServicos) do
  begin
    var J := BuscaBinaria(AServicos, I);
    var ComAtual := Int64(AServicos[I].ValorCentavos);

    if J >= 0 then
      ComAtual := ComAtual + MelhorAte[J];

    var SemAtual: Int64 := 0;

    if I > 0 then
      SemAtual := MelhorAte[I - 1];

    MelhorAte[I] := Max(ComAtual, SemAtual);
  end;

  Result := MelhorAte[High(MelhorAte)];
end;

{ TServico }

class function TServico.Adicionar(AIni, AFim, AVal: Integer): TServico;
begin
  Result.Inicio := AIni;
  Result.Fim := AFim;
  Result.ValorCentavos := AVal;
end;

begin
  try
    Assert(MaiorFaturamento([
      TServico.Adicionar(3, 6, 70), 
      TServico.Adicionar(1, 3, 50), 
      TServico.Adicionar(1, 6, 100), 
      TServico.Adicionar(6, 8, 30)
    ]) = 150);
    
    Assert(MaiorFaturamento([
      TServico.Adicionar(0, 2, 40), 
      TServico.Adicionar(2, 4, 40), 
      TServico.Adicionar(0, 4, 100)
    ]) = 100);

    Assert(MaiorFaturamento([
      TServico.Adicionar(2, 5, 30), 
      TServico.Adicionar(2, 5, 90), 
      TServico.Adicionar(5, 7, 10)
    ]) = 100);

    Assert(MaiorFaturamento([]) = 0);

    Assert(MaiorFaturamento([
      TServico.Adicionar(0, 1, 0)
    ]) = 0);

    Assert(MaiorFaturamento([
      TServico.Adicionar(0, 4, 20), 
      TServico.Adicionar(1, 3, 70), 
      TServico.Adicionar(2, 5, 60)
    ]) = 70);

    Assert(MaiorFaturamento([
      TServico.Adicionar(0, 1, 1000000000), 
      TServico.Adicionar(1, 2, 1000000000), 
      TServico.Adicionar(2, 3, 1000000000)
    ]) = 3000000000);
  except
    on E: Exception do
      Writeln(E.ClassName, ': ', E.Message);
  end;
end.

