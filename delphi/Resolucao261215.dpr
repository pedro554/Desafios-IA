program Resolucao261215;

{$APPTYPE CONSOLE}

{$R *.res}

uses
  System.SysUtils, Generics.Collections, Generics.Defaults;

function BuscaLinear(ALista: TArray<Integer>; AAlvo: Integer): Integer;
begin
  Result := -1;
  
  for var I := 0 to Length(ALista) - 1 do
  begin
    if ALista[I] < AAlvo then
      Exit(I);
  end;
end;

function PrimeiraCaixaComEspaco(const Ocupacao: TArray<Integer>; Capacidade: Integer): Integer;
begin
  if Length(Ocupacao) = 0 then
    Exit(-1);
  
  Result := BuscaLinear(Ocupacao, Capacidade);
end;

begin
  try
    Assert(PrimeiraCaixaComEspaco([5, 3, 0, 5], 5) = 1);
    Assert(PrimeiraCaixaComEspaco([0, 5], 5) = 0);
    Assert(PrimeiraCaixaComEspaco([5, 5, 4], 5) = 2);
    Assert(PrimeiraCaixaComEspaco([5], 5) = -1);
    Assert(PrimeiraCaixaComEspaco([], 5) = -1);
    Assert(PrimeiraCaixaComEspaco([4, 0, 5], 5) = 0);
    Assert(PrimeiraCaixaComEspaco([5, 5, 4, 0], 5) = 2);
    Assert(PrimeiraCaixaComEspaco([2, 2, 2, 1], 2) = 3);
    Assert(PrimeiraCaixaComEspaco([1, 1, 0, 1], 1) = 2);
    Assert(PrimeiraCaixaComEspaco([99], 100) = 0);
    Assert(PrimeiraCaixaComEspaco([3, 3, 3, 3], 3) = -1);
  except
    on E: Exception do
      Writeln(E.ClassName, ': ', E.Message);
  end;
end.
