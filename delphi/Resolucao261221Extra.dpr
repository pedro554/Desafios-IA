program Resolucao261221Extra;

{$APPTYPE CONSOLE}

{$R *.res}


uses
  System.SysUtils,
  System.Generics.Collections;

(*
  Você recebe uma lista de pedidos. Cada pedido tem um código de cliente, 
  um valor em centavos e um indicador de pagamento. Retorne um dicionário com o total pago por cliente.

  Some apenas os pedidos com Pago = True. 
  Se um cliente tiver somente pedidos pendentes, ele fica fora do resultado. 
  Um pedido pago de valor zero conta, então o cliente pode aparecer com total 0.
*)

type
  TPedido = record
    CodigoCliente: Integer;
    ValorCentavos: Int64;
    Pago: Boolean;
    class function Add(ACodigoCliente: Integer; AValorCentavos: Int64; APago: Boolean): TPedido; static;
  end;

{ TPedido }

class function TPedido.Add(ACodigoCliente: Integer; AValorCentavos: Int64; APago: Boolean): TPedido;
begin
  Result.CodigoCliente := ACodigoCliente;
  Result.ValorCentavos := AValorCentavos;
  Result.Pago := APago;
end;

function TotalPagoPorCliente(const Pedidos: TArray<TPedido>): TDictionary<Integer, Int64>;
begin
  var Total: TDictionary<Integer, Int64> := TDictionary<Integer, Int64>.Create;
  var Pedido: TPedido;
  try
    for Pedido in Pedidos do
    begin
      if not Pedido.Pago then
        Continue;

      var ValorAtual: Int64 := 0;
        
      if Total.TryGetValue(Pedido.CodigoCliente, ValorAtual) then
        Total.AddOrSetValue(Pedido.CodigoCliente, ValorAtual + Pedido.ValorCentavos)
      else
        Total.AddOrSetValue(Pedido.CodigoCliente, Pedido.ValorCentavos);
    end;

    Result := Total;
    
    Total := nil;
  finally
    Total.Free;
  end;
end;

begin
  try
    var Totais := TotalPagoPorCliente([
      TPedido.Add(10, 1500, True),
      TPedido.Add(20, 800, True),
      TPedido.Add(10, 2500, False),
      TPedido.Add(10, 500, True)
    ]);
    try
      Assert(Totais.Count = 2);
      Assert(Totais[10] = 2000);
      Assert(Totais[20] = 800);
    finally
      Totais.Free;
    end;

    var Totais2 := TotalPagoPorCliente([TPedido.Add(30, 900, False)]);
    try
      Assert(Totais.Count = 0);
    finally
      Totais2.Free;
    end;

    var Totais3 := TotalPagoPorCliente([TPedido.Add(40, 0, True)]);
    try
      Assert(Totais.Count = 1);
      Assert(Totais[40] = 0);
    finally
      Totais3.Free;
    end;

    var Totais4 := TotalPagoPorCliente([]);
    try
      Assert(Totais.Count = 0);
    finally
      Totais4.Free;
    end;
  except
    on E: Exception do
      Writeln(E.ClassName, ': ', E.Message);
  end;

end.
