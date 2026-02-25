--In class activity 
--showing tables 
show tables;

--describing tables 
describe table cars;
describe table dealers;
describe table cars_dealers;

--selecting data 
select * from cars;
select * from dealers;
select * from cars_dealers;

--Query using all of the SQL Keywords 
select cd.dealer_id,
    D.DEALER_NAME,
    cd.dealer_id,
    c.make,
    c.model
from cars_dealers cd
inner join cars c on c.car_id=cd.car_id
inner join dealers d on d.dealer_id=cd.dealer_id
where make='Tesla'
order by d.dealer_name;

--semi structured data review 
select 
    f.key,
    f.value
from cars_dealers cd,
lateral flatten (input => special_offers) f
where cd.dealer_id=1 and cd.car_id=1;

--queries that use array_name[index] and variant_name:key::type 

select dealer_id,
    dealer_name,
    specialties[0]::string as specialties_first
from dealers;

select dealer_id,
    car_id,
  special_offers:discount::number as discount
from cars_dealers;

--unstructured data practice 
select car_id,
    make,
    model,
    description,
    ai_similarity(description, 'Car or truck that would be good in the snow') as similarity_score_snow
from cars
order by similarity_score_snow desc;

--another practice using the description
select dealer_name,
    location,
    dealer_id,
    description,
    ai_similarity(description, 'Car dealership sells affordable vehicles') as affordability
from dealers
order by affordability desc;

--interview questions query 
select car_id,
    dealer_id,
    special_offers
from cars_dealers;


