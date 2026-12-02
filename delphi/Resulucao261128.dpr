program Resulucao261128;

{$APPTYPE CONSOLE}

{$R *.res}

uses
  System.SysUtils;

function MaiorIntervaloEquilibrado(const Movimentos: TArray<Integer>): Integer;
begin
  var Soma: Int64 := 0;
  var MaiorSequencia: TArray<TArray<Integer>> := [];
  var SequenciaAtual: TArray<Integer> := [];
  
  // O vetor pode ter de 0 a 200.000 elementos. Cada valor está entre -1.000.000.000 e 1.000.000.000.
  // Vetor vazio [] → 0
  if (Length(Movimentos) <= 0) or (Length(Movimentos) > 200000) then
    Exit(0);

  // Um único zero [0] → 1. Um único valor negativo [-7] → 0. 
  if (Length(Movimentos) = 1) and (Movimentos[0] <= 0) then
    Exit(0);

  // criar um looping do inicio ao fim, somando todos os registros
  // quando achar a soma que da 0, adiciona o array no array de resultados
  for var I := Low(Movimentos) to High(Movimentos) do
  begin
    for var J := I to High(Movimentos) do
    begin
      // alimenta o array da sequencia que esta sendo processada
      SetLength(SequenciaAtual, Length(SequenciaAtual) + 1);
      SequenciaAtual[Length(SequenciaAtual) - 1] := Movimentos[J];
      
      // realiza a soma de todos os valores da sequencia para ver se chegou a zero
      Soma := 0;
      for var X := Low(SequenciaAtual) to High(SequenciaAtual) do
        Soma := Soma + SequenciaAtual[X];

      // se a soma da sequencia resultar em 0, adiciona ao array das sequencias para comparar depois
      if Soma = 0 then
      begin
        SetLength(MaiorSequencia, Length(MaiorSequencia) + 1);
        MaiorSequencia[Length(MaiorSequencia) - 1] := SequenciaAtual;
      end;
    end;
    SequenciaAtual := [];
  end;

  // compara os arrays para ver qual o maior e retorna o tamanho
  var Maior: Integer := 0;
  for var I := Low(MaiorSequencia) to High(MaiorSequencia) do
    if Length(MaiorSequencia[I]) > Maior then
      Maior := Length(MaiorSequencia[I]);
  
  Result := Maior;
end;

begin
  try
    var r: TArray<Integer> := [7, 4, -1, -3, 0, 8];
    var x: TArray<Integer> := [2, -2, 5, -5];
    var y: TArray<Integer> := [3, 1, 2];
    var a: TArray<Integer> := [2, -1, 4];
    var b: TArray<Integer> := [7, 0, 5];
    var c: TArray<Integer> := [0, 0, 0, 0];
    var d: TArray<Integer> := [8, 3, -1, -2, 7];
    var e: TArray<Integer> := [9, 2, 0, -2];
    var f: TArray<Integer> := [4, -4, 9, 3, -3];
    var g: TArray<Integer> := [4, -4, 2, -1, -1, 7];
    Writeln(MaiorIntervaloEquilibrado(r));
    Writeln(MaiorIntervaloEquilibrado(x));
    Writeln(MaiorIntervaloEquilibrado(y));
    Writeln(MaiorIntervaloEquilibrado(a));
    Writeln(MaiorIntervaloEquilibrado(b));
    Writeln(MaiorIntervaloEquilibrado(c));
    Writeln(MaiorIntervaloEquilibrado(d));
    Writeln(MaiorIntervaloEquilibrado(e));
    Writeln(MaiorIntervaloEquilibrado(f));
    Writeln(MaiorIntervaloEquilibrado(g));
    
    Readln;
  except
    on E: Exception do
      Writeln(E.ClassName, ': ', E.Message);
  end;
end.
