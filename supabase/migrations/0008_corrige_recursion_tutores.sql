-- 0008 — Corrige "infinite recursion detected in policy for relation familia_tutores".
-- La política tutores_propios consultaba la misma tabla familia_tutores dentro de su condición,
-- lo que hacía fallar cualquier lectura que pasara por ella (incluida la de perfiles al entrar).
-- Se reemplaza la subconsulta por una función security definer, igual que familia_de/monitora_de.

create or replace function public.tutor_de_familia(fam uuid) returns boolean
language sql stable security definer set search_path = public as $$
  select exists (select 1 from public.familia_tutores where familia_id = fam and perfil_id = auth.uid())
$$;

drop policy if exists tutores_propios on public.familia_tutores;
create policy tutores_propios on public.familia_tutores for select
  using (perfil_id = auth.uid() or public.tutor_de_familia(familia_id));
