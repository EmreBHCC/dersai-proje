create policy "kendi notunu duzenle" on public.notes for update
  using (auth.uid() = user_id) with check (auth.uid() = user_id);

create policy "kendi notunu sil" on public.notes for delete
  using (auth.uid() = user_id);
