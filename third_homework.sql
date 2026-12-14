-- 1-QISM. ODDIY GURUHLASH (bitta ustun bo'yicha)

select * from airport;
select * from person;
select * from p;
select * from flight;
select * from sp;

-- 1)  Har bir davlatda nechtadan aeroport bor? (Airport)

select country, sum(numberofrunways) from airport
group by country;

-- 2)  Har bir davlat uchun: qatorlar soni, NumberOfRunways ma'lumoti
--     mavjud qatorlar soni, jami, o'rtacha, eng kam va eng ko'p
--     uchish-qo'nish yo'lakchalari sonini chiqaring.
--     (Airport — COUNT(*) va COUNT(ustun) farqiga e'tibor bering)

select 
  country, 
  count(city) as count_city, 
  sum(numberofrunways) as sum_number_of_runways 
from airport
group by country;

-- 3)  Jins bo'yicha odamlar soni, o'rtacha yoshi, eng yosh va eng katta
--     odamning yoshini toping.
--     (PERSON)

select 
  sex, 
  count(*) as total_people, 
  avg(age) as avg_age, 
  max(age) as max_age, 
  min(age) as min_age
from person
group by sex;



-- 4)  Har bir rangda nechta mahsulot bor va ularning o'rtacha o'lchami
--     qanday?
--     (P)

select 
  color, 
  count(*) as count_products,
  avg(size) as avg_size
from p
group by color

-- 5)  Qaysi shahardan nechta reys jo'nagan?
--     (Flight)

select 
  arrcity, count(*)
from flight
group by arrcity;

-- 6)  Har bir ta'minotchi nechta xil mahsulot yetkazgan, jami miqdor
--     qancha va eng katta partiya qancha bo'lgan?
--     (SP)

select sid, count(pid), sum(qty), max(qty) 
from sp
group by sid;

---------------------------------------------------------------------

-- 2-QISM. BIR NECHA USTUN BO'YICHA GURUHLASH va DISTINCT

select * from flight;
select * from deliverers;

-- 7)  Har bir yo'nalish (qayerdan → qayerga) bo'yicha nechta reys bor?
--     (Flight)

select
  departcity,
  arrcity,
  COUNT(*) AS flight_count
from flight
group by departcity, arrcity;

-- 8)  Har bir samolyot turi nechta reysda ishlatilgan va nechta XIL
--     shaharga uchgan?
--     (Flight — COUNT(DISTINCT ...))

select 
  planetype, 
  count(*) as total_flights
  count(distinct arrcity) AS count_distinct
from flight
group by planetype;

-- 9)  Shahar va jins kesimida nechta kuryer bor? Har bir guruh uchun eng
--     katta yoshdagi xodimning tug'ilgan yili va oxirgi ishga kirgan yilni
--     ham chiqaring.
--     (DELIVERERS)

select 
  town, 
  sex,
  count(delivererid),
  min(year_of_birth),
  max(year_joined)
from deliverers
group by town, sex;

-- 10) Har bir o'quv yili va semestr kesimida nechta fan bor?
--     (COURSE)

select year, semester, count(coursename) from course
group by year, semester;

---------------------------------------------------------------------

-- 3-QISM. HAVING (guruhlarni filtrlash)
-- ---------------------------------------------------------------------

-- 11) Bir martadan ortiq takrorlangan yo'nalishlarni toping (dublikatlar).
--     (Flight)

select arrcity from flight
group by arrcity
having count(arrcity) > 1;

-- 12) Faqat 2022-yil mart oyidagi reyslarni oling; shahar bo'yicha
--     guruhlab, kamida 2 ta reysi bo'lgan shaharlarni va ularning eng erta
--     jo'nash vaqtini chiqaring.
--     (Flight — WHERE + GROUP BY + HAVING + ORDER BY)

select * from flight;

select 
	arrcity, 
	count(*), 
	min(departuretime) as earliest_departure
from flight
where day >= '2022-03-01' and day < '2022-04-01'
group by arrcity
having count(*) >= 2
order by earliest_departure;


-- 13) O'rtacha oylik ijara narxi 500 dan yuqori bo'lgan kvartiralarni
--     toping (shartnomalar soni, o'rtacha narx, eng qimmat narx bilan).
--     (LEASING_CONTRACT)

select * from LEASING_CONTRACT;

select 
	fcode, 
	count(*) as count_contract,
	avg(monthlyprice) as avg_monthlyprice,
	max(monthlyprice) as max_monthlyprice
from LEASING_CONTRACT
group by fcode
having avg(monthlyprice) >= 500;


-- 14) Kamida 2 ta farzandi bor ota-onalarni toping.
--     (PARENT)

select * from parent

select parentname, count(childname) as children_count from PARENT
group by parentname
having count(distinct childname) >= 2;

-- 4-QISM. GROUP BY + JOIN
-- ---------------------------------------------------------------------

-- 15) Har bir jurnalda nechta maqola bor va ular nechta xil mavzuni
--     qamrab olgan?
--     (MAGAZINE + ARTICLE)

select m.mid, m.mname, count(*), count(distinct topic) from magazine as m
join article as a on m.mid = a.mid
group by m.mid;

-- 16) Har bir jurnaldagi maqolalar sonini chiqaring — maqolasi umuman
--     yo'q jurnallar ham 0 qiymat bilan ko'rinsin.
--     (MAGAZINE LEFT JOIN ARTICLE)

select m.mid, count(a.aid) from magazine as m
left join article as a on m.mid = a.mid
group by m.mid;

-- 17) Har bir uchuvchi nechta xil samolyotni uchira oladi va ular
--     orasidagi eng uzoq masofa qancha? Faqat birdan ortiq samolyot
--     uchira oladiganlarni ko'rsating.
--     (PILOT + CERTIFICATE + AIRCRAFT)

select * from PILOT;
select * from CERTIFICATE;
select * from AIRCRAFT;

-- 18) Dengizchilarning tajriba darajasi (Expertise) kesimida nechta
--     dengizchi bor va ular jami nechta band (booking) qilgan?
--     (SAILOR + BOOKING)



-- 19) Har bir kuryer nechta jarima to'lagan va jami summasi qancha?
--     Jarimasi yo'qlar ham 0 bilan ko'rinsin.
--     (DELIVERERS + PENALTIES)


-- 5-QISM. IFODA BO'YICHA GURUHLASH
-- ---------------------------------------------------------------------

-- 20) Ijara shartnomalari boshlangan YIL kesimida: shartnomalar soni,
--     o'rtacha oylik narx va jami oylik summani chiqaring.
--     (LEASING_CONTRACT — EXTRACT(YEAR FROM StartDate))


-- QO'SHIMCHA SAVOLLAR (ixtiyoriy)
-- ---------------------------------------------------------------------

-- Q1) Har bir rang uchun mahsulotlar nomini bitta satrga vergul bilan
--     yig'ib chiqaring.  (P — STRING_AGG)

-- Q2) Har bir shaharda jami nechta kuryer, shundan nechtasi erkak va
--     nechtasi ayol?  (DELIVERERS — FILTER)

-- Q3) Har bir davlat bo'yicha aeroportlar va yo'lakchalar sonini
--     chiqaring, oxirida umumiy YAKUN qatori ham bo'lsin.
--     (Airport — ROLLUP)

-- Q4) Talabalarning o'rtacha bahosi ichidan eng yuqorisini toping.
--     (passed_exam — FROM ichida subquery)

-- Q5) Eng ko'p reys jo'natgan shaharni toping.
--     (Flight — ORDER BY + LIMIT)
