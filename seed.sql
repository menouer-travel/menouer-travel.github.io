-- ============================================================
--  منصة منور ترافل — Menouer Travel Platform
--  بيانات أولية / Seed data — run AFTER schema.sql
--  الموظفون (الرقم السري الأولي 1234 للجميع، يتبدل إجباريا
--  في أول دخول) + الإعدادات + الزبائن المستوردين من السجل القديم.
-- ============================================================

-- ---------- الموظفون / Employees (PIN الأولي: 1234) ----------
insert into employees (id, name, role, job_title, can_sell, pin_hash, must_change_pin, active) values
  (1, 'صابر قندوزي', 'manager', 'المدير العام', false, '03ac674216f3e15c761ee1a5e255f067953623c8b388b4459e13f978d7c846f4', true, true),
  (2, 'انصاف', 'reception', 'الاستقبال والتسويق والمبيعات', false, '03ac674216f3e15c761ee1a5e255f067953623c8b388b4459e13f978d7c846f4', true, true),
  (3, 'نور الهدى', 'reception', 'الاستقبال والتسويق والمبيعات', false, '03ac674216f3e15c761ee1a5e255f067953623c8b388b4459e13f978d7c846f4', true, true),
  (4, 'مروة يعقوبي', 'accounting', 'المحاسبة', true, '03ac674216f3e15c761ee1a5e255f067953623c8b388b4459e13f978d7c846f4', true, true)
on conflict (id) do nothing;

-- ---------- الإعدادات / Settings ----------
insert into settings (id, commission_base, commission_rate, quality_bonus, monthly_target)
values (1, 'profit', 10, null, null)
on conflict (id) do nothing;

-- ---------- الزبائن / Clients (100 زبون مستورد من السجل القديم) ----------
insert into clients (first_name, last_name, phone, channel, interest, priority, notes, assigned_employee_id, created_by_id, follow_status) values
  ('samir', '', '0554363267', 'whatsapp', 'billet', 'interested', 'مستورد من السجل القديم. الحالة السابقة: NON VENDU. المسؤولة في السجل: Non renseigné. ملاحظات: omra', 1, 1, 'new'),
  ('زبون قديم', '5782', '0673345782', 'whatsapp', 'billet casa /cair', 'interested', 'مستورد من السجل القديم. الحالة السابقة: NON VENDU. المسؤولة في السجل: Non renseigné.', 1, 1, 'new'),
  ('زبون قديم', '9435', '0771289435', 'whatsapp', 'billet cair', 'interested', 'مستورد من السجل القديم. الحالة السابقة: NON VENDU. المسؤولة في السجل: Non renseigné.', 1, 1, 'new'),
  ('bilel', '', '0550887957', 'whatsapp', 'voyage organise', 'interested', 'مستورد من السجل القديم. الحالة السابقة: NON VENDU. المسؤولة في السجل: Non renseigné. ملاحظات: a partir de 10 juillet', 1, 1, 'new'),
  ('زبون قديم', '8802', '0672628802', 'whatsapp', 'visa', 'very_interested', 'مستورد من السجل القديم. الحالة السابقة: VENDU. المسؤولة في السجل: Hichem.', 1, 1, 'new'),
  ('YOUCEF', '', '0776561681', 'whatsapp', 'BILLET TURQUIE', 'very_interested', 'مستورد من السجل القديم. الحالة السابقة: VENDU. المسؤولة في السجل: Hadjer.', 1, 1, 'new'),
  ('BENDJOUDI', '', '0550580298', 'whatsapp', 'ASSURANCE DE VOYAGE', 'very_interested', 'مستورد من السجل القديم. الحالة السابقة: VENDU. المسؤولة في السجل: Hichem.', 1, 1, 'new'),
  ('زبون قديم', '7769', '0550337769', 'whatsapp', 'RESERVATION D''HOTEL', 'very_interested', 'مستورد من السجل القديم. الحالة السابقة: VENDU. المسؤولة في السجل: Hichem.', 1, 1, 'new'),
  ('زبون قديم', '4294', '0784044294', 'whatsapp', 'billet telex', 'very_interested', 'مستورد من السجل القديم. الحالة السابقة: VENDU. المسؤولة في السجل: Hichem.', 1, 1, 'new'),
  ('زبون قديم', '1306', '0771601306', 'whatsapp', 'omra pour couple', 'interested', 'مستورد من السجل القديم. الحالة السابقة: NON VENDU. المسؤولة في السجل: Non renseigné. ملاحظات: la fain juillet debut aout', 1, 1, 'new'),
  ('SLIMANE', '', '0771321851', 'whatsapp', 'VISA GRECE', 'very_interested', 'مستورد من السجل القديم. الحالة السابقة: VENDU. المسؤولة في السجل: Hadjer.', 1, 1, 'new'),
  ('soualhi', 'salah', '0655233496', 'whatsapp', 'visa turquie', 'interested', 'مستورد من السجل القديم. الحالة السابقة: NON VENDU. المسؤولة في السجل: Non renseigné.', 1, 1, 'new'),
  ('(coiffeure', ')', '0798717203', 'whatsapp', 'visa turquie', 'interested', 'مستورد من السجل القديم. الحالة السابقة: NON VENDU. المسؤولة في السجل: Non renseigné.', 1, 1, 'new'),
  ('saleh', '', '0696985756', 'whatsapp', 'visa uk', 'interested', 'مستورد من السجل القديم. الحالة السابقة: NON VENDU. المسؤولة في السجل: Non renseigné.', 1, 1, 'new'),
  ('بوحاجيلة', 'رانيا أحلام', '0798768610', 'whatsapp', 'voyage organise', 'interested', 'مستورد من السجل القديم. الحالة السابقة: NON VENDU. المسؤولة في السجل: Non renseigné. ملاحظات: debout de aout', 1, 1, 'new'),
  ('الحاجة', '', '0661383007', 'whatsapp', 'VOYAGE OMRA', 'interested', 'مستورد من السجل القديم. الحالة السابقة: NON VENDU. المسؤولة في السجل: Non renseigné. ملاحظات: OCTOBER', 1, 1, 'new'),
  ('زبون قديم', '3637', '0550403637', 'whatsapp', 'voyage organise', 'interested', 'مستورد من السجل القديم. الحالة السابقة: NON VENDU. المسؤولة في السجل: Non renseigné. ملاحظات: hotel monister', 1, 1, 'new'),
  ('nadjib', '', '0675374504', 'whatsapp', 'billet', 'very_interested', 'مستورد من السجل القديم. الحالة السابقة: VENDU. المسؤولة في السجل: Hadjer.', 1, 1, 'new'),
  ('mohamed', '', '0553994768', 'whatsapp', 'RESERVATION D''HOTEL', 'very_interested', 'مستورد من السجل القديم. الحالة السابقة: VENDU. المسؤولة في السجل: Hadjer.', 1, 1, 'new'),
  ('زبون قديم', '3128', '0559503128', 'whatsapp', 'VOYAGE ORGANISE', 'interested', 'مستورد من السجل القديم. الحالة السابقة: NON VENDU. المسؤولة في السجل: Non renseigné. ملاحظات: SEPTEMBER', 1, 1, 'new'),
  ('فيالة', 'منال', '0665841066', 'whatsapp', 'BILLET', 'interested', 'مستورد من السجل القديم. الحالة السابقة: NON VENDU. المسؤولة في السجل: Non renseigné. ملاحظات: 26 27 JUILLET', 1, 1, 'new'),
  ('زبون قديم', '5796', '0541765796', 'whatsapp', 'omra', 'interested', 'مستورد من السجل القديم. الحالة السابقة: NON VENDU. المسؤولة في السجل: Non renseigné. ملاحظات: 20oct    30oct', 1, 1, 'new'),
  ('farouk', '', '0771090396', 'whatsapp', 'visa turquie', 'interested', 'مستورد من السجل القديم. الحالة السابقة: NON VENDU. المسؤولة في السجل: Non renseigné. ملاحظات: نهاية صلاحية الفيزا  و لم يستعملها', 1, 1, 'new'),
  ('ayad', '', '0564567261', 'whatsapp', 'voyage organise tunis', 'interested', 'مستورد من السجل القديم. الحالة السابقة: NON VENDU. المسؤولة في السجل: Non renseigné.', 1, 1, 'new'),
  ('SAAD', 'GUENDOUZI', '0551465151', 'whatsapp', 'VISA CHINE', 'very_interested', 'مستورد من السجل القديم. الحالة السابقة: VENDU. المسؤولة في السجل: Hadjer.', 1, 1, 'new');
insert into clients (first_name, last_name, phone, channel, interest, priority, notes, assigned_employee_id, created_by_id, follow_status) values
  ('rafik', 'guerouache', '0551773792', 'whatsapp', 'BILLET OMRA', 'very_interested', 'مستورد من السجل القديم. الحالة السابقة: VENDU. المسؤولة في السجل: Hadjer.', 1, 1, 'new'),
  ('زبون قديم', '2477', '0542332477', 'whatsapp', 'voyage organise', 'interested', 'مستورد من السجل القديم. الحالة السابقة: NON VENDU. المسؤولة في السجل: Non renseigné.', 1, 1, 'new'),
  ('عياد', 'عبد القادر', '0564567278', 'whatsapp', 'voyage organise', 'very_interested', 'مستورد من السجل القديم. الحالة السابقة: VENDU. المسؤولة في السجل: Hadjer.', 1, 1, 'new'),
  ('زبون قديم', '0474', '0799690474', 'whatsapp', 'billet', 'very_interested', 'مستورد من السجل القديم. الحالة السابقة: VENDU. المسؤولة في السجل: Hadjer. ملاحظات: ALLER SIMPLE', 1, 1, 'new'),
  ('زبون قديم', '4594', '0550974594', 'whatsapp', 'VOYAGE ORGANISE', 'interested', 'مستورد من السجل القديم. الحالة السابقة: À VÉRIFIER. المسؤولة في السجل: Non renseigné. ملاحظات: يروح وحدو AUTORISATION', 1, 1, 'new'),
  ('beghdad', '', '0779609423', 'whatsapp', 'voyage organise', 'very_interested', 'مستورد من السجل القديم. الحالة السابقة: VENDU. المسؤولة في السجل: Hadjer.', 1, 1, 'new'),
  ('زبون قديم', '8891', '0555018891', 'whatsapp', 'VOYAGE ORGANISE', 'interested', 'مستورد من السجل القديم. الحالة السابقة: NON VENDU. المسؤولة في السجل: Non renseigné. ملاحظات: PAR BUS', 1, 1, 'new'),
  ('fatima', '', '0776767669', 'whatsapp', 'voyage organise', 'very_interested', 'مستورد من السجل القديم. الحالة السابقة: VENDU. المسؤولة في السجل: Hadjer.', 1, 1, 'new'),
  ('زبون قديم', '6801', '0793506801', 'whatsapp', 'VISA', 'interested', 'مستورد من السجل القديم. الحالة السابقة: NON VENDU. المسؤولة في السجل: Non renseigné. ملاحظات: الكفالة 18 سنة', 1, 1, 'new'),
  ('زبون قديم', '0215', '0552340215', 'whatsapp', 'VISA OMRA', 'interested', 'مستورد من السجل القديم. الحالة السابقة: NON VENDU. المسؤولة في السجل: Non renseigné.', 1, 1, 'new'),
  ('زبون قديم', '5305', '0784745305', 'whatsapp', 'visa', 'interested', 'مستورد من السجل القديم. الحالة السابقة: NON VENDU. المسؤولة في السجل: Non renseigné. ملاحظات: الكفالة من طرف احد من العائلة', 1, 1, 'new'),
  ('زبون قديم', '5739', '0771035739', 'whatsapp', 'billet', 'interested', 'مستورد من السجل القديم. الحالة السابقة: NON VENDU. المسؤولة في السجل: Non renseigné.', 1, 1, 'new'),
  ('زبون قديم', '0341', '0669130341', 'whatsapp', 'voyage organise', 'very_interested', 'مستورد من السجل القديم. الحالة السابقة: VENDU. المسؤولة في السجل: Hadjer.', 1, 1, 'new'),
  ('زبون قديم', '2311', '0551152311', 'whatsapp', 'visa chine', 'interested', 'مستورد من السجل القديم. الحالة السابقة: À VÉRIFIER. المسؤولة في السجل: Maroua. ملاحظات: عيطنا محكمناهاش', 1, 1, 'new'),
  ('YOUCEF', '', '0774503063', 'whatsapp', 'BILLET', 'interested', 'مستورد من السجل القديم. الحالة السابقة: À VÉRIFIER. المسؤولة في السجل: Insaf. ملاحظات: شراه علينا', 2, 1, 'new'),
  ('زبون قديم', '6849', '0745236849', 'whatsapp', 'OMRA BEILLET', 'interested', 'مستورد من السجل القديم. الحالة السابقة: À VÉRIFIER. المسؤولة في السجل: Maroua. ملاحظات: هيا BILLET و هو  فهمها vip', 1, 1, 'new'),
  ('زبون قديم', '3964', '0779563964', 'whatsapp', 'BILLET', 'interested', 'مستورد من السجل القديم. الحالة السابقة: À VÉRIFIER. المسؤولة في السجل: Insaf. ملاحظات: هيا BILLET و هو  فهمها vip', 2, 1, 'new'),
  ('YACINE', '', '0771321605', 'whatsapp', 'COURSA TUNIS-ALG', 'interested', 'مستورد من السجل القديم. الحالة السابقة: À VÉRIFIER. المسؤولة في السجل: Maroua. ملاحظات: ملقيتلوش عيطت لعزيز اجونس تونس', 1, 1, 'new'),
  ('CLIENTE', 'TELEPHONE', '0557698952', 'whatsapp', 'TOUR ALGER CENTRE', 'interested', 'مستورد من السجل القديم. الحالة السابقة: À VÉRIFIER. المسؤولة في السجل: Maroua. ملاحظات: عيطت لمهدي 0553,51,26,13', 1, 1, 'new'),
  ('CLIENTE', 'WTSP', '0784456881', 'whatsapp', 'OMRA RAMADANE', 'interested', 'مستورد من السجل القديم. الحالة السابقة: À VÉRIFIER. المسؤولة في السجل: Maroua.', 1, 1, 'new'),
  ('CLIENTE', 'WTSP', '0553781590', 'whatsapp', 'BEILLET RAMADAHNE', 'interested', 'مستورد من السجل القديم. الحالة السابقة: À VÉRIFIER. المسؤولة في السجل: Maroua / Insaf. ملاحظات: هدرت معها و بعتلها', 1, 1, 'new'),
  ('CLIENTE', 'WTSP', '0540085414', 'whatsapp', 'OMRA DECEMBRE', 'interested', 'مستورد من السجل القديم. الحالة السابقة: À VÉRIFIER. المسؤولة في السجل: Maroua.', 1, 1, 'new'),
  ('CLIENTE', 'WTSP', '0558062400', 'whatsapp', 'OMRA DECEMBRE', 'interested', 'مستورد من السجل القديم. الحالة السابقة: À VÉRIFIER. المسؤولة في السجل: Insaf. ملاحظات: بعتلها و مريبونداتش', 2, 1, 'new'),
  ('CLIENTE', 'WTSP', '0541554670', 'whatsapp', 'OMRA RAMADANE', 'interested', 'مستورد من السجل القديم. الحالة السابقة: À VÉRIFIER. المسؤولة في السجل: Insaf. ملاحظات: TCHOF W T3AWEDELNA', 2, 1, 'new'),
  ('appele', '', '0661330041', 'whatsapp', 'omra novembre', 'interested', 'مستورد من السجل القديم. الحالة السابقة: À VÉRIFIER. المسؤولة في السجل: Insaf. ملاحظات: OMRAH 10 NOV 35000', 2, 1, 'new');
insert into clients (first_name, last_name, phone, channel, interest, priority, notes, assigned_employee_id, created_by_id, follow_status) values
  ('kimouch', '', '0540764107', 'whatsapp', 'omra fin novembre', 'interested', 'مستورد من السجل القديم. الحالة السابقة: À VÉRIFIER. المسؤولة في السجل: Insaf. ملاحظات: PAS ENCORE 359000', 2, 1, 'new'),
  ('CLIENTE', '', '0778353043', 'whatsapp', 'LONDRE', 'interested', 'مستورد من السجل القديم. الحالة السابقة: À VÉRIFIER. المسؤولة في السجل: Maroua. ملاحظات: ELLE NOUS ENVOIS LA COPIE DU PASSPORT', 1, 1, 'new'),
  ('زبون قديم', '2428', '0775932428', 'whatsapp', 'FIN OCT/', 'interested', 'مستورد من السجل القديم. الحالة السابقة: À VÉRIFIER. المسؤولة في السجل: Insaf. ملاحظات: il nous a pas envoyer pasport', 2, 1, 'new'),
  ('WAHTS', '', '0559472453', 'whatsapp', 'DECEMBRE', 'interested', 'مستورد من السجل القديم. الحالة السابقة: À VÉRIFIER. المسؤولة في السجل: Insaf. ملاحظات: B3ATLO SUR WHATS', 2, 1, 'new'),
  ('WAHTS', '', '0672434737', 'whatsapp', 'JANVIER', 'interested', 'مستورد من السجل القديم. الحالة السابقة: À VÉRIFIER. المسؤولة في السجل: Insaf. ملاحظات: B3ATLO SUR WHATS', 2, 1, 'new'),
  ('APELLE', '', '0771230046', 'whatsapp', '1 MOIS A DECM', 'interested', 'مستورد من السجل القديم. الحالة السابقة: À VÉRIFIER. المسؤولة في السجل: Nour El Houda.', 3, 1, 'new'),
  ('APELLE', '', '0557772153', 'whatsapp', 'omra ramadan 15JRS', 'interested', 'مستورد من السجل القديم. الحالة السابقة: À VÉRIFIER. المسؤولة في السجل: Nour El Houda. ملاحظات: houssam فندق رخيص على انجم انطلاق وهران', 3, 1, 'new'),
  ('زبون قديم', '0416', '0550830416', 'whatsapp', '2JRS', 'interested', 'مستورد من السجل القديم. الحالة السابقة: À VÉRIFIER. المسؤولة في السجل: Nour El Houda. ملاحظات: MADITLO LES OFFRE W NZID NHAWSLO', 3, 1, 'new'),
  ('WAHTS', '', '0771713817', 'whatsapp', 'dec  9 jrs', 'interested', 'مستورد من السجل القديم. الحالة السابقة: À VÉRIFIER. المسؤولة في السجل: Insaf. ملاحظات: housam', 2, 1, 'new'),
  ('whatsp', '', '0554923623', 'whatsapp', 'a partir 15 dec 9 j', 'interested', 'مستورد من السجل القديم. الحالة السابقة: À VÉRIFIER. المسؤولة في السجل: Nour El Houda. ملاحظات: 419000', 3, 1, 'new'),
  ('apl', '', '0656062422', 'whatsapp', '8 jours f decembre', 'interested', 'مستورد من السجل القديم. الحالة السابقة: À VÉRIFIER. المسؤولة في السجل: Insaf. ملاحظات: houssam', 2, 1, 'new'),
  ('venu', '', '0668779118', 'whatsapp', 'a partir 14 nov', 'interested', 'مستورد من السجل القديم. الحالة السابقة: À VÉRIFIER. المسؤولة في السجل: Insaf. ملاحظات: houssam', 2, 1, 'new'),
  ('apl', '', '0792429319', 'whatsapp', '7JRS', 'interested', 'مستورد من السجل القديم. الحالة السابقة: À VÉRIFIER. المسؤولة في السجل: Nour El Houda.', 3, 1, 'new'),
  ('apl', '', '0553081005', 'whatsapp', '6JOUR', 'interested', 'مستورد من السجل القديم. الحالة السابقة: À VÉRIFIER. المسؤولة في السجل: Nour El Houda. ملاحظات: ANI NHWSLO RKHIS', 3, 1, 'new'),
  ('apl', '', '0563483188', 'whatsapp', 'CZL', 'interested', 'مستورد من السجل القديم. الحالة السابقة: À VÉRIFIER. المسؤولة في السجل: Nour El Houda. ملاحظات: B3TLO', 3, 1, 'new'),
  ('apl', '', '0771405286', 'whatsapp', 'DU 2 AU 15 DEC', 'interested', 'مستورد من السجل القديم. الحالة السابقة: À VÉRIFIER. المسؤولة في السجل: Insaf. ملاحظات: CHERCH MOIN CHERE', 2, 1, 'new'),
  ('RECEPTION', 'AU BUREAU', '0660150769', 'whatsapp', 'DECEMBRE', 'interested', 'مستورد من السجل القديم. الحالة السابقة: À VÉRIFIER. المسؤولة في السجل: Insaf. ملاحظات: !', 2, 1, 'new'),
  ('WHATS', '', '0549197599', 'whatsapp', 'DECEMBRE', 'interested', 'مستورد من السجل القديم. الحالة السابقة: À VÉRIFIER. المسؤولة في السجل: Insaf. ملاحظات: NZID NHAWESLO', 2, 1, 'new'),
  ('WHATS', '', '0550725048', 'whatsapp', 'ALG -SHANG-GUANZ 30N-15DEC', 'interested', 'مستورد من السجل القديم. الحالة السابقة: À VÉRIFIER. المسؤولة في السجل: Insaf.', 2, 1, 'new'),
  ('WHATS', '', '0551880589', 'whatsapp', 'ALG -GUANZHOU', 'interested', 'مستورد من السجل القديم. الحالة السابقة: À VÉRIFIER. المسؤولة في السجل: Insaf.', 2, 1, 'new'),
  ('WHATS', '', '0562151947', 'whatsapp', 'ALG - GIANZHOU EGYPTAIR', 'interested', 'مستورد من السجل القديم. الحالة السابقة: À VÉRIFIER. المسؤولة في السجل: Insaf. ملاحظات: 2-11 DEC', 2, 1, 'new'),
  ('WHATS+T', 'TIKTOK', '0770836932', 'whatsapp', 'ALG -SHANGAI', 'interested', 'مستورد من السجل القديم. الحالة السابقة: À VÉRIFIER. المسؤولة في السجل: Insaf. ملاحظات: DU 28-13 DEC', 2, 1, 'new'),
  ('RECEPTIONER', '', '0557808629', 'whatsapp', 'ALG -GUANZHOU', 'interested', 'مستورد من السجل القديم. الحالة السابقة: À VÉRIFIER. المسؤولة في السجل: Insaf. ملاحظات: DECE MOIN CH', 2, 1, 'new'),
  ('APL', '', '0542558215', 'whatsapp', 'ALG -GUANZHOU', 'interested', 'مستورد من السجل القديم. الحالة السابقة: À VÉRIFIER. المسؤولة في السجل: Insaf. ملاحظات: DU 13 AU 22 DEC', 2, 1, 'new'),
  ('APL', '', '0666398939', 'whatsapp', 'ALG -SHANGAI', 'interested', 'مستورد من السجل القديم. الحالة السابقة: À VÉRIFIER. المسؤولة في السجل: Insaf. ملاحظات: 18MARS AU 25', 2, 1, 'new');
insert into clients (first_name, last_name, phone, channel, interest, priority, notes, assigned_employee_id, created_by_id, follow_status) values
  ('APL', '', '0550593320', 'whatsapp', 'ALG -GUANZOU', 'interested', 'مستورد من السجل القديم. الحالة السابقة: À VÉRIFIER. المسؤولة في السجل: Insaf. ملاحظات: 27 NOV --06DEC', 2, 1, 'new'),
  ('RECEPCIONER', '', '0795199217', 'whatsapp', 'OMRAH', 'interested', 'مستورد من السجل القديم. الحالة السابقة: À VÉRIFIER. المسؤولة في السجل: Insaf.', 2, 1, 'new'),
  ('APL', '', '0540890567', 'whatsapp', 'OMRAH', 'interested', 'مستورد من السجل القديم. الحالة السابقة: À VÉRIFIER. المسؤولة في السجل: Insaf. ملاحظات: أبراج الصفوة  DECEMBRE', 2, 1, 'new'),
  ('wtsp', '', '0562987378', 'whatsapp', 'alg/can', 'very_interested', 'مستورد من السجل القديم. الحالة السابقة: VENDU. المسؤولة في السجل: Nour El Houda.', 3, 1, 'new'),
  ('receptioner', '', '0550503194', 'whatsapp', 'alg/gva', 'very_interested', 'مستورد من السجل القديم. الحالة السابقة: VENDU. المسؤولة في السجل: Nour El Houda. ملاحظات: yuguhk', 3, 1, 'new'),
  ('apl', '', '0657827078', 'whatsapp', 'czl', 'very_interested', 'مستورد من السجل القديم. الحالة السابقة: VENDU. المسؤولة في السجل: Nour El Houda.', 3, 1, 'new'),
  ('WTSP', '', '0791031642', 'whatsapp', 'ALG/CAN', 'very_interested', 'مستورد من السجل القديم. الحالة السابقة: VENDU. المسؤولة في السجل: Nour El Houda.', 3, 1, 'new'),
  ('WHATS', '', '0556013081', 'whatsapp', 'BILLET', 'very_interested', 'مستورد من السجل القديم. الحالة السابقة: VENDU. المسؤولة في السجل: Insaf.', 2, 1, 'new'),
  ('REC', '', '0554311487', 'whatsapp', 'ALG/CAN', 'very_interested', 'مستورد من السجل القديم. الحالة السابقة: VENDU. المسؤولة في السجل: Nour El Houda.', 3, 1, 'new'),
  ('WTSP', '', '0774036856', 'whatsapp', 'CAN', 'interested', 'مستورد من السجل القديم. الحالة السابقة: À VÉRIFIER. المسؤولة في السجل: Nour El Houda.', 3, 1, 'new'),
  ('WTSP', '', '0660468285', 'whatsapp', 'CAN', 'interested', 'مستورد من السجل القديم. الحالة السابقة: À VÉRIFIER. المسؤولة في السجل: Nour El Houda.', 3, 1, 'new'),
  ('WTSP', '', '0791254853', 'whatsapp', 'CAN', 'interested', 'مستورد من السجل القديم. الحالة السابقة: À VÉRIFIER. المسؤولة في السجل: Nour El Houda.', 3, 1, 'new'),
  ('WTSP', '', '0699456899', 'whatsapp', 'CAN', 'interested', 'مستورد من السجل القديم. الحالة السابقة: À VÉRIFIER. المسؤولة في السجل: Nour El Houda.', 3, 1, 'new'),
  ('WTSP', '', '0674146644', 'whatsapp', 'CAN', 'interested', 'مستورد من السجل القديم. الحالة السابقة: À VÉRIFIER. المسؤولة في السجل: Nour El Houda.', 3, 1, 'new'),
  ('WTSP', '', '0559897940', 'whatsapp', 'CAN', 'interested', 'مستورد من السجل القديم. الحالة السابقة: À VÉRIFIER. المسؤولة في السجل: Nour El Houda.', 3, 1, 'new'),
  ('WTSP', '', '0658770772', 'whatsapp', 'CAN', 'interested', 'مستورد من السجل القديم. الحالة السابقة: À VÉRIFIER. المسؤولة في السجل: Nour El Houda.', 3, 1, 'new'),
  ('WTSP', '', '0551756477', 'whatsapp', 'CAN', 'interested', 'مستورد من السجل القديم. الحالة السابقة: À VÉRIFIER. المسؤولة في السجل: Nour El Houda.', 3, 1, 'new'),
  ('WTSP', '', '0553583210', 'whatsapp', 'CAN', 'interested', 'مستورد من السجل القديم. الحالة السابقة: À VÉRIFIER. المسؤولة في السجل: Nour El Houda.', 3, 1, 'new'),
  ('whatsp', '', '0798909192', 'whatsapp', 'BILLET', 'top', 'مستورد من السجل القديم. الحالة السابقة: EN COURS. المسؤولة في السجل: Insaf.', 2, 1, 'new'),
  ('APPELE', '', '0553676833', 'whatsapp', 'BILLET', 'interested', 'مستورد من السجل القديم. الحالة السابقة: À VÉRIFIER. المسؤولة في السجل: Insaf.', 2, 1, 'new'),
  ('WHATS', '', '0783319860', 'whatsapp', 'BILLET + VISA', 'interested', 'مستورد من السجل القديم. الحالة السابقة: À VÉRIFIER. المسؤولة في السجل: Insaf.', 2, 1, 'new'),
  ('WHATS', '', '0781410977', 'whatsapp', 'OMRAH', 'interested', 'مستورد من السجل القديم. الحالة السابقة: À VÉRIFIER. المسؤولة في السجل: Insaf. ملاحظات: DEPART ORAN', 2, 1, 'new'),
  ('WHATS', '', '0540330322', 'whatsapp', 'BILLET', 'interested', 'مستورد من السجل القديم. الحالة السابقة: À VÉRIFIER. المسؤولة في السجل: Insaf.', 2, 1, 'new'),
  ('WHATS', '', '0564592462', 'whatsapp', 'BILLET', 'interested', 'مستورد من السجل القديم. الحالة السابقة: À VÉRIFIER. المسؤولة في السجل: Insaf.', 2, 1, 'new'),
  ('APPELE', '', '0770350659', 'whatsapp', 'BILLET', 'interested', 'مستورد من السجل القديم. الحالة السابقة: À VÉRIFIER. المسؤولة في السجل: Insaf.', 2, 1, 'new');
