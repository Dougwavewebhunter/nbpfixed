-- Stage 9: expanded service categories, job application counter, richer ad slots

ALTER TABLE public.service_requests ADD COLUMN IF NOT EXISTS applications_count integer NOT NULL DEFAULT 0;

CREATE OR REPLACE FUNCTION public.increment_request_applications(request_id_input uuid)
RETURNS void
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
BEGIN
  UPDATE public.service_requests
  SET applications_count = COALESCE(applications_count, 0) + 1
  WHERE id = request_id_input;
END;
$$;
GRANT EXECUTE ON FUNCTION public.increment_request_applications(uuid) TO authenticated;

-- Add more ad positions support. Existing ads table remains compatible.
ALTER TABLE public.ads ADD COLUMN IF NOT EXISTS slot_number integer DEFAULT 1;
ALTER TABLE public.ads ADD COLUMN IF NOT EXISTS pricing_tier text DEFAULT 'standard';

-- Broad South African marketplace categories. Safe to run repeatedly.
WITH data(name, slug, icon) AS (VALUES
  ('Plumbing','plumbing','Wrench'),('Electrical','electrical','Zap'),('IT Services','it-services','Laptop'),('Digital & Creative','digital-creative','Palette'),('Mechanics','mechanics','Car'),('Hair & Beauty','hair-beauty','Scissors'),('Construction','construction','HardHat'),('Cleaning','cleaning','Sparkles'),('Painting','painting','PaintBucket'),('Welding & Metalwork','welding-metalwork','Flame'),('Home Repairs','home-repairs','Hammer'),('Security','security','Shield'),('DSTV & Satellite','dstv-satellite','Satellite'),('Garden & Landscaping','garden-landscaping','Leaf'),('Borehole & Water','borehole-water','Droplets'),('Transport & Moving','transport-moving','Truck'),('Events','events','PartyPopper'),('Tutoring & Training','tutoring-training','GraduationCap'),('Professional Services','professional-services','Briefcase'),('Legal Services','legal-services','Scale'),('Health & Wellness','health-wellness','HeartPulse'),('Automotive Services','automotive-services','CarFront'),('Real Estate & Property','real-estate-property','Home'),('Farming & Agriculture','farming-agriculture','Tractor'),('Manufacturing & Repairs','manufacturing-repairs','Factory'),('Food & Catering','food-catering','Utensils'),('Pets & Animal Services','pets-animal-services','PawPrint'),('Other Services','other-services','MoreHorizontal')
)
INSERT INTO public.categories(name, slug, icon)
SELECT name, slug, icon FROM data
ON CONFLICT (slug) DO UPDATE SET name = EXCLUDED.name, icon = EXCLUDED.icon;

WITH subs(cat_slug, name, slug) AS (VALUES
('plumbing','Leak repair','leak-repair'),('plumbing','Geyser repair','geyser-repair'),('plumbing','Blocked drains','blocked-drains'),('plumbing','Emergency plumbing','emergency-plumbing'),
('electrical','House wiring','house-wiring'),('electrical','Solar installation','solar-installation'),('electrical','Inverter installation','inverter-installation'),('electrical','Compliance certificate','compliance-certificate'),
('it-services','Computer repairs','computer-repairs'),('it-services','Website design','website-design'),('it-services','App development','app-development'),('it-services','Network setup','network-setup'),('it-services','Cybersecurity','cybersecurity'),('it-services','POS systems','pos-systems'),
('digital-creative','Graphic design','graphic-design'),('digital-creative','Logo design','logo-design'),('digital-creative','Social media marketing','social-media-marketing'),('digital-creative','SEO','seo'),('digital-creative','Video editing','video-editing'),
('mechanics','Mobile mechanic','mobile-mechanic'),('mechanics','BMW specialist','bmw-specialist'),('mechanics','Mercedes specialist','mercedes-specialist'),('mechanics','Toyota specialist','toyota-specialist'),('mechanics','Diagnostics','diagnostics'),
('hair-beauty','Braiding','braiding'),('hair-beauty','Nails','nails'),('hair-beauty','Manicure','manicure'),('hair-beauty','Pedicure','pedicure'),('hair-beauty','Facials','facials'),('hair-beauty','Barber','barber'),
('construction','Building contractors','building-contractors'),('construction','Renovations','renovations'),('construction','Roofing','roofing'),('construction','Tiling','tiling'),('construction','Paving','paving'),('construction','Waterproofing','waterproofing'),
('cleaning','Home cleaning','home-cleaning'),('cleaning','Office cleaning','office-cleaning'),('cleaning','Deep cleaning','deep-cleaning'),('cleaning','Carpet cleaning','carpet-cleaning'),
('painting','Interior painting','interior-painting'),('painting','Exterior painting','exterior-painting'),('painting','Roof painting','roof-painting'),
('welding-metalwork','Gate welding','gate-welding'),('welding-metalwork','Burglar bars','burglar-bars'),('welding-metalwork','Carports','carports'),('welding-metalwork','Steel structures','steel-structures'),
('home-repairs','Handyman','handyman'),('home-repairs','Appliance repairs','appliance-repairs'),('home-repairs','Locksmith','locksmith'),('home-repairs','TV mounting','tv-mounting'),
('security','CCTV installation','cctv-installation'),('security','Alarm systems','alarm-systems'),('security','Electric fencing','electric-fencing'),('security','Gate motors','gate-motors'),
('dstv-satellite','DSTV installation','dstv-installation'),('dstv-satellite','Dish alignment','dish-alignment'),('dstv-satellite','Signal repairs','signal-repairs'),
('garden-landscaping','Garden services','garden-services'),('garden-landscaping','Tree felling','tree-felling'),('garden-landscaping','Irrigation','irrigation'),('garden-landscaping','Pool cleaning','pool-cleaning'),
('borehole-water','Borehole drilling','borehole-drilling'),('borehole-water','Pump installation','pump-installation'),('borehole-water','Water tank installation','water-tank-installation'),
('transport-moving','Furniture removals','furniture-removals'),('transport-moving','Bakkie hire','bakkie-hire'),('transport-moving','Courier services','courier-services'),('transport-moving','Towing','towing'),
('events','Photography','photography'),('events','Videography','videography'),('events','DJ','dj'),('events','Catering','catering'),('events','Decor','decor'),
('tutoring-training','Maths tutor','maths-tutor'),('tutoring-training','Science tutor','science-tutor'),('tutoring-training','Coding lessons','coding-lessons'),('tutoring-training','Driving lessons','driving-lessons'),
('professional-services','Accounting','accounting'),('professional-services','Tax services','tax-services'),('professional-services','Business registration','business-registration'),('professional-services','Insurance broker','insurance-broker'),
('legal-services','Lawyers','lawyers'),('legal-services','Family law','family-law'),('legal-services','Labour law','labour-law'),('legal-services','Contracts','contracts'),
('health-wellness','Personal trainer','personal-trainer'),('health-wellness','Physiotherapy','physiotherapy'),('health-wellness','Home nursing','home-nursing'),('health-wellness','Counselling','counselling'),
('automotive-services','Car wash','car-wash'),('automotive-services','Valet','valet'),('automotive-services','Windscreen repairs','windscreen-repairs'),('automotive-services','Tracking installation','tracking-installation'),
('real-estate-property','Estate agents','estate-agents'),('real-estate-property','Property management','property-management'),('real-estate-property','Home inspection','home-inspection'),
('farming-agriculture','Fencing','fencing'),('farming-agriculture','Irrigation','farm-irrigation'),('farming-agriculture','Tractor services','tractor-services'),
('manufacturing-repairs','Machine repairs','machine-repairs'),('manufacturing-repairs','Fabrication','fabrication'),('manufacturing-repairs','Tailoring','tailoring'),
('food-catering','Home catering','home-catering'),('food-catering','Corporate catering','corporate-catering'),('food-catering','Bakery','bakery'),('food-catering','Private chef','private-chef'),
('pets-animal-services','Dog grooming','dog-grooming'),('pets-animal-services','Pet sitting','pet-sitting'),('pets-animal-services','Pet training','pet-training'),
('other-services','Custom request','custom-request'),('other-services','Labour hire','labour-hire'),('other-services','Errands','errands')
)
INSERT INTO public.subcategories(category_id, name, slug)
SELECT c.id, s.name, s.slug FROM subs s JOIN public.categories c ON c.slug = s.cat_slug
ON CONFLICT (category_id, slug) DO UPDATE SET name = EXCLUDED.name;
