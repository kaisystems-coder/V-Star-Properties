-- A rental that has been let closes as 'Rented', not 'Sold'.
-- Additive: every existing row still passes the widened check.

alter table public.listings drop constraint listings_status_check;
alter table public.listings
  add constraint listings_status_check
  check (status in ('Active','Pending','Sold','Rented'));
