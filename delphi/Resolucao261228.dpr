program Resolucao261228;

{$APPTYPE CONSOLE}

{$R *.res}

uses
  System.SysUtils, Generics.Defaults, Generics.Collections, System.Math;

(*
  Uma lista contém notas em várias situações. Cada registro tem o número da nota e sua situação atual. 
  Retorne um array com os números das notas rejeitadas em ordem crescente.
  Se nenhuma nota estiver rejeitada, retorne um array vazio. 
  Se o mesmo número aparecer em dois registros rejeitados, inclua esse número duas vezes.
*)

type
  TSituacaoNota = (snAberta, snTransmitida, snCancelada, snRejeitada);

  TNota = record
    Numero: Integer;
    Situacao: TSituacaoNota;
    class function Add(aNumero: Integer; aSituacao: TSituacaoNota): TNota; static;
  end;

function ListarNotasRejeitadas(const Notas: TArray<TNota>): TArray<Integer>;
begin
  Result := nil;
  
  var Nota: TNota;
  for Nota in Notas do
  begin
    if Nota.Situacao <> snRejeitada then
      Continue;

    SetLength(Result, Length(Result) + 1);
    Result[Length(Result) - 1] := Nota.Numero;
  end;

  TArray.Sort<Integer>(Result, TComparer<Integer>.Construct(
    function(const Left, Right: Integer): Integer
    begin
      Result := CompareValue(Left, Right);
    end
  ));
end;

{ TNota }

class function TNota.Add(aNumero: Integer; aSituacao: TSituacaoNota): TNota;
begin
  Result.Numero := aNumero;
  Result.Situacao := aSituacao;
end;

begin
  try
    ListarNotasRejeitadas([
      TNota.Add(42, snRejeitada), 
      TNota.Add(10, snTransmitida), 
      TNota.Add(18, snRejeitada), 
      TNota.Add(7, snAberta)]
    );

    ListarNotasRejeitadas([
      TNota.Add(9, snRejeitada), 
      TNota.Add(3, snRejeitada), 
      TNota.Add(9, snRejeitada)]
    );

    ListarNotasRejeitadas([
      TNota.Add(4, snCancelada), 
      TNota.Add(2, snAberta)]
    );

    ListarNotasRejeitadas([
      TNota.Add(999999, snRejeitada)]
    );

    ListarNotasRejeitadas([]);
  except
    on E: Exception do
      Writeln(E.ClassName, ': ', E.Message);
  end;
end.
