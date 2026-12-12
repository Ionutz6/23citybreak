-- 23ai: route_prices păstrează doar weekenduri vineri → duminică (2 nopți), ca prețul afișat să corespundă datelor din linkul Kiwi/Skyscanner.
-- Rândurile vechi (joi/sâmbătă sau 3 nopți) au dus la prețuri care nu se regăseau la furnizori (ex. Berlin 69 € era joi → duminică).
delete from public.route_prices
where extract(dow from out_date) <> 5 or (back_date - out_date) <> 2;
