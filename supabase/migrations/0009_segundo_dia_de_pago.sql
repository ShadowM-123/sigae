-- 0009 · Pagos quincenales: un segundo día de pago opcional por familia.
-- Si una familia tiene dia_de_pago = 15 y dia_de_pago_2 = 30, se generan dos pagos al mes.
-- Cuando el mes no tiene ese día (p. ej. 30 en febrero), el pago cae el último día del mes.
-- monto_mensual se interpreta como el monto de cada pago.
alter table public.familias
  add column if not exists dia_de_pago_2 smallint check (dia_de_pago_2 between 1 and 31);
comment on column public.familias.dia_de_pago_2 is 'Segundo día de pago del mes (opcional, para pagos quincenales).';
