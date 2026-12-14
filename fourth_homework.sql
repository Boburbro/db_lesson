-- ------------------------------
-- ## 1-QISM. SUBQUERY (Ichki so'rovlar)

--    1. Maoshi barcha uchuvchilarning o'rtacha maoshidan yuqori bo'lgan uchuvchilarni toping. (Jadvallar: PILOT)

select * from pilot 
where salary > (select avg(salary) from pilot);

--    2. Eng ko'p yo'lovchi sig'diradigan samolyot(lar)ni aniqlang. (Jadvallar: Plane)

select * from plane 
where numberofpassengers = (
	select numberofpassengers from plane
	order by numberofpassengers desc 
	limit 1
);

--    3. Har bir uchuvchining maoshi va uning o'rtacha maoshdan farqini hisoblang. (Jadvallar: PILOT)

select 
	pid, 
	pname, 
	salary, 
	(select avg(salary) from pilot) - salary  as diffrence 
from pilot;

--    4. Bitta shahardan o'rtacha nechta reys uchishini, eng ko'p reys sonini va jami shaharlar sonini hisoblang. (Jadvallar: Flight)

select * from flight;

--    5. Kamida bitta sertifikati bor uchuvchilarni aniqlang (IN operatori orqali). (Jadvallar: PILOT, CERTIFICATE)

select * from PILOT 
where pid in (
	select distinct pid from CERTIFICATE
);

--    6. Hech qanday sertifikati yo'q uchuvchilarni toping (NOT IN operatori orqali). (Jadvallar: PILOT, CERTIFICATE)

select * from PILOT 
where pid not in (
	select distinct pid from CERTIFICATE
);


--    7. Hech qanday ishga biriktirilmagan "bekorchi"larni NOT IN (NULL muammosini hisobga olib) va NOT EXISTS orqali aniqlang. (Jadvallar: bekorchi, ish)

select * from bekorchi
where id in (
	select bid from ish 
	where bid is not null
);

--    8. Kamida bir marta band qilingan (booking qilingan) qayiqlarni toping (EXISTS orqali). (Jadvallar: BOAT, BOOKING)

select * from boat 
where bid in (
	select distinct bid from booking
);

select * 
from boat b 
where exists (
	select 1
	from booking bk
	where bk.bid = b.bid
);

--    9. Hech qachon qayiq band qilmagan dengizchilarni aniqlang (NOT EXISTS orqali). (Jadvallar: SAILOR, BOOKING)

select * 
from SAILOR s
where not exists (
	select 1
	from booking bk
	where bk.sid = s.sid
);

--    10. London omborida saqlanadigan istalgan (kamida bitta) mahsulotdan kattaroq o'lchamli mahsulotlarni toping (ANY operatori orqali). (Jadvallar: P)

select * from p
where size > any (
	select size
	from p
	where store = 'London'
);

--    11. Barcha sertifikatlangan uchuvchilarning maoshidan yuqori maosh oluvchi uchuvchilarni aniqlang (ALL operatori orqali). (Jadvallar: PILOT, CERTIFICATE)

select * from pilot
where salary > all (
	select 
		inner_pilot.salary 
	from certificate
	join pilot as inner_pilot on certificate.pid = inner_pilot.pid
);

--    12. Har bir kvartira o'z shahridagi o'rtacha maydondan (surface) kattami yoki yo'qligini tekshirib, shunday kvartiralarni toping (Korrelyatsiyalangan subquery). (Jadvallar: FLAT)
--    13. O'rtacha reys sonidan ko'proq reys jo'natadigan shaharlarni aniqlang (HAVING ichida subquery). (Jadvallar: Flight)
--    14. Har bir jurnaldagi maqolalar sonini va eng ko'p maqolaga ega jurnalni toping (CTE / WITH orqali). (Jadvallar: MAGAZINE, ARTICLE)

-- ------------------------------
-- ## 2-QISM. TUPLE / ROW CONSTRUCTOR

--    1. Toshkentdan Dushanbega uchadigan reyslarni aniqlang (Oddiy Row Constructor bilan). (Jadvallar: Flight)
--    2. Berilgan bir nechta (davlat, shahar) juftliklariga mos keladigan aeroportlarni bitta shartda tekshirib toping. (Jadvallar: Airport)
--    3. High (yuqori) darajali dengizchilar tomonidan band qilingan ko'k (Blue) rangli qayiqlar bandlovlarini (SId, BId juftligi bo'yicha) aniqlang. (Jadvallar: BOOKING, SAILOR, BOAT)
--    4. Kurslar ichidan 2-kurs 1-semestrdan keyingi barcha kurslarni vaqt bo'yicha leksikografik tartibda toping. (Jadvallar: COURSE)
--    5. Juftliklar ichidan mavjud bo'lmagan (bekorchi, ish) juftliklarini toping (NOT IN va NOT EXISTS farqi bilan). (Jadvallar: bekorchi, ish)
--    6. Har bir jo'nash shahri uchun eng uzoq davom etadigan reys(lar)ni guruh maksimumlari shabloni orqali toping. (Jadvallar: Flight)
--    7. Bir xil yo'nalishga (boshlanish va yakuniy manzil) ega bo'lgan sayohatlar juftligini ROW() kalit so'zi bilan aniqlang. (Jadvallar: TRIP)

-- ------------------------------
-- ## 3-QISM. TO'PLAM AMALLARI (UNION / INTERSECT / EXCEPT)

--    1. Reyslarda qatnashadigan barcha shaharlarning (jo'nash va yetib borish) yagona ro'yxatini tuzing (UNION). (Jadvallar: Flight)
--    2. Reyslardagi jo'nash va yetish shaharlari sonini UNION ALL va UNION yordamida alohida hisoblab, farqini ko'ring. (Jadvallar: Flight)
--    3. Bazadagi barcha uchuvchilar, dengizchilar, bemorlar va shifokorlarning ismlarini bitta umumiy ro'yxatga birlashtiring. (Jadvallar: PILOT, SAILOR, PATIENT, DOCTOR)
--    4. Ham jo'nash, ham yetib borish shahri bo'lgan shaharlarni (kesishmasini) toping (INTERSECT). (Jadvallar: Flight)
--    5. Quyidagilarni aniqlang (EXCEPT yordamida):
--    * a) Faqat reys jo'natadigan, lekin reys qabul qilmaydigan shaharlar. (Jadvallar: Flight)
--       * b) Aeroporti bor, lekin birorta ham reysda qatnashmaydigan shaharlar. (Jadvallar: Airport, Flight)
--       * c) Faqat reys qabul qiladigan, lekin reys jo'natmaydigan shaharlar. (Jadvallar: Flight)
--    6. Jo'nash va yetish shaharlari o'rtasidagi ayirma va kesishmani dublikatlar sonini hisobga olgan holda toping (EXCEPT ALL va INTERSECT ALL). (Jadvallar: Flight)
--    7. Imtihon topshirgan talabalar ichidan tuple (ko'p ustun) darajasida to'plam amallarini bajaring. (Jadvallar: passed_exam)
--    8. Hech qachon jarima to'lamagan yetkazib beruvchilarni 3 xil usulda (EXCEPT, NOT IN, NOT EXISTS) aniqlang. (Jadvallar: DELIVERERS, PENALTIES)
--    9. Relational Division ("Hammasi" masalasi) bo'yicha quyidagilarni toping:
--    * a) Barcha mahsulotlarni yetkazib beradigan ta'minotchilar (NOT EXISTS + EXCEPT). (Jadvallar: S, P, SP)
--       * b) Barcha mahsulotlarni yetkazib beradigan ta'minotchilar (Qo'sh NOT EXISTS bilan). (Jadvallar: S, P, SP)
--       * c) Barcha 'AirBus' samolyotlariga sertifikati bor uchuvchilar. (Jadvallar: PILOT, AIRCRAFT, CERTIFICATE)
--       * d) Barcha mahsulotlarni yetkazib beradigan ta'minotchilar (COUNT alternativ yechimi). (Jadvallar: SP, P)
   