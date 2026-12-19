program Resolucao261218;

{$APPTYPE CONSOLE}

{$R *.res}

uses
  System.SysUtils;

(*
  Uma loja repõe todo produto cujo estoque está abaixo do mínimo. 
  Se o estoque for igual ao mínimo, o produto fica fora da reposição. 
  A função deve retornar quantos produtos precisam ser repostos.
*)

function ContarReposicoes(const Estoques: TArray<Integer>; Minimo: Integer): Integer;
var Estoque: Integer;
begin
  Result := 0;
  for Estoque in Estoques do
    if Estoque < Minimo then
      Inc(Result);
end;

begin
  try
    Assert(ContarReposicoes([2, 5, 8], 5) = 1);
    Assert(ContarReposicoes([5], 5) = 0);
    Assert(ContarReposicoes([0, 1, 2], 3) = 3);
    Assert(ContarReposicoes([0, 2], 0) = 0);
    Assert(ContarReposicoes([], 5) = 0);
  except
    on E: Exception do
      Writeln(E.ClassName, ': ', E.Message);
  end;
end.

