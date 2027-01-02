# Cane Truck Log

A shared harvest truck board. Tap the truck number when it is loaded, watch trucks move
Waiting → In route, and get a daily report, a day-to-day report and an
all-farms report. Each farm is separate. Plain static site (no build step) on
Vercel, with Supabase for the database and sign-in.

## Build 2027-01-02.1 (live 2 Jan 2027): when each field was opened and when it was harvested

**Owner's word, 2 Jan:** "Any way I know I started harvest with opening up fields and when harvested, any way to put that in as well?" "When I marked
it, it is when we were cutting in that field." "Then when moved to next field I open a new field."

- **The rule:** each harvest record is a day the machines cut in that field. The first is when it was opened, the last when it was harvested.
  Where the records cover less than 90% of a field, later days the harvesters opened it count too; with neither, the days of trucks logged on it.
- **Map > Harvest > Opened (new layer):** each field colored by half month with its date on it. Opened / Harvested switches between the first and
  the last day. Under it, the fields opened (or harvested) day by day. Print / share map carries it.
- **A field's Harvest page:** opened, harvested, the days between, and each day cut with its acres. Several fields picked: a table.
- **Add a day cut** (there, or Harvest in Add a record): puts in a missing day. A wrong day is deleted in Records.

No database changes. Checked in a test browser at phone and laptop size, English and Spanish, with Edgard's real map and its 262 harvest records
(141 fields, all matched). Saving was checked up to what is sent, not against the database. Not seen signed in.
To go back: copy `index-2027-01-01.5.html` over `index.html`.

## Build 2027-01-01.5 (was live 1 Jan 2027): Back, View report and Share PDF on what was added

**Owner's word, 1 Jan:** "Also need a back button on all additions and comparisons and prints papers and have view and share reports."

- **Show on the map** (a number tapped in the Variety breakdown or the Numbers, a color tapped in the key, a Show button in Compare treatments):
  the "Showing ..." bar is now **above the map**, with **‹ Back** first. Back clears the pick, puts the map back where it was, and takes the page
  back to the number that was tapped. "Show all" clears it and stays at the map. The bar used to sit under the map: on a phone that was behind the
  bottom buttons.
- **Compare treatments** has three buttons at its top: **‹ Back** (closes it), **View report** and **Share PDF**.
  - View report opens the comparison on a page of its own with Back, Share PDF and Print PDF, the same page the Variability report uses: the table,
    like for like, inside the field (when a part is marked), the notes, then the map as it shows with its colors. Tap a Show button first and the
    report's map has that side picked out.
- **Print map is now "Print / share map"** (More, on every layer, and the button on the Yield map). It opens the map's report on that same kind
  of page: **‹ Back, Share PDF, Print PDF**.
  - The map is drawn again as a picture: the fields, lines and labels that show, at the zoom that shows, cut to the fields in view. It is on white,
    without the satellite picture, so it reads on paper. White and yellow outlines made for the satellite picture get a dark line under them, and
    the colors are made a little fuller.
  - Under it: the colors' key, what is picked out (the Showing line), on Records the acres applied and left with the products and the comparison if
    it is open, on the Yield map the table of each field next to the mill, then the Variety breakdown and the Numbers for what is showing.
  - This replaces the page that sent the live map to the printer. That page had no way back on a phone until the printing was over, and it could
    not be shared. What is lost: the satellite picture behind the fields on paper.

No database changes. Nothing new is saved.

Checked in a test browser at phone and laptop size on Edgard's real field map and records with made-up harvest numbers. The map's report was opened on
all 22 layers and its picture set beside the screen on six of them (TRS, Variety, Day cut, Records, picked fields, and a made-up yield map of 216,000
points, which took a quarter of a second). Share PDF gave a PDF that was opened and read (map, key, tables; a wide map goes on a sideways page).
Print PDF opens the PDF. Back from a tapped number returned the page to the number (619 to 619). Compare treatments: Back closes it; View report and
Share PDF carry the same numbers as the screen, the inside-the-field table too (made-up section); a Show pick is on the report's map. Spanish and dark
mode read right. The earlier checks still pass, except the ones for the old print page, which is gone. No script errors. Not seen signed in, on a real
phone, or printed on paper. The satellite picture is not in the test browser at all.
To go back: copy `index-2027-01-01.4.html` over `index.html`.

## Build 2027-01-01.4 (was live 1 Jan 2027): Compare treatments at every level, inside the field too

**Owner's word, 1 Jan:** "Make it intra field as well", and "Inter field and tract and farm wide".

**Map > Records > Compare treatments** now covers four levels. The line under the title says which one it is on.

- **The whole farm:** the track menu on Whole farm, no fields picked.
- **A track:** pick the track.
- **Between fields:** pick the fields on the map. Only those are compared. (One field picked is that field alone; it was two or more before.)
- **Inside the field (new):** a treatment that went on part of a field is set against the rest of the same field. Its own table, under the first:
  the treated part, the rest of the field, and the difference, in acres, tons per acre, TRS, sugar per acre, brix, pol and fiber.
  - Where it went comes from **Sections**: pick the field, tap Sections, draw a strip or square on it, and tap the record **Only here** (a test
    strip) or **Not here** (a piece that was skipped). CaneTrax has no other way to know which part of a field a record was on: the records
    carry acres, not a shape.
  - The numbers come from inside each part: tons per acre from the recorders' yield points, TRS, brix, pol and fiber from the wagons' paths.
    The same engine as Sections > Spray, so only on the account with the yield map.
  - With "Against" on another product, it is the ground that got the first and not the second against the ground that got the second and not
    the first.
  - Fields with no part marked are not in this table. It says how to mark one when there are none.
- **Show: Treated on part of the field** puts on the map the fields the whole-field table leaves out because the record covers part of their acres.
  Those are the ones to mark.

No database changes. Nothing new is saved: sections are saved by Sections, as before.

Checked in a test browser at phone size on Edgard's real field map and records with made-up harvest numbers. Inside the field: a made-up section over
the north half of field 81 Columbia, with yield points of 50 tons per acre inside it and 40 outside: marked Only here it read 50.0 on 5.5 ac against
40.0 on 5.9 ac (the field is 11.4), a difference of +10.0; marked Not here it read the other way round. No section: it says how to mark one. Farm,
track, six fields picked and one field picked each gave their own numbers, and the farm and track numbers still match the hand count from
2027-01-01.3. An account without the yield map shows no inside table. The earlier checks still pass. No script errors. Not seen with a real section,
real yield points or real mill numbers: nobody has drawn a section yet.
To go back: copy `index-2027-01-01.3.html` over `index.html`.

## Build 2027-01-01.3 (was live 1 Jan 2027): Compare treatments

**Owner's word, 1 Jan:** "Could the records show differences between treatments. Like to select a treatment vs the other?" It can be fertilizer, spray
or planting spray treatments.

**Map > Records > Compare treatments** (a button under the acres applied and left; every kind of record but Harvest).

- **Treatment:** pick a fertilizer, or a product from the spray, ripener, insect or planting records showing. The number after each name is its fields.
  "Any record of this kind" is there too.
- **Against:** "Fields without it" (the fields that did not get it at all), or another product (the fields that got that one and not the first).
- **What it shows:** each side's fields, acres, tons per acre, TRS, sugar per acre, brix, pol and fiber, and the **Difference**.
- **Like for like (same variety and stubble):** the same comparison made inside each variety and stubble that has fields on both sides, weighted by the
  acres the two sides share there. 885 plant cane is only set against 885 plant cane, so a variety or a plant cane that yields more does not pass for
  the treatment. When no variety and stubble is on both sides it says so, and the plain numbers are all there is.
- **Show** buttons put either side on the map (the same yellow edge as tapping a number).
- **Where:** the fields picked (two or more), else the track, else the farm, for the year of records showing.

Rules it follows:
- Only fields cut with weighed tons count (the same test the Map uses for tons per acre).
- Only work done before the field was cut counts. A fall spray after the cut belongs to next crop. A trash burn is not a treatment of the cane.
- A field counts as treated when the records cover 90% of its acres or more. A field that got it on part of its acres, or got both products, is left
  out and counted in the note under the table. For a test on part of a field, Sections (Only here / Not here) is the tool.
- One product spelled two ways counts as one, under the spelling used most: Power max 3 and Powernax3, Vantacor and Vanticour, Triclorpir and Tryclopir.
  (Names of six letters or more, the same first letter, one or two letters apart.) Without this the misspelled fields would count as "did not get it".
  A product typed as "Imidacloprid 4 + MSO" counts as both. The records themselves are not changed.
- Under three fields on a side it says: a hint, not a result.
- Planting treatments show nothing until the first harvest after planting is in: the fields planted this year have not been cut.

What it cannot tell: fields differ in more than the treatment (soil, drainage, the day cut). Like for like takes out variety and stubble only.

No database changes. Nothing is saved: it reads the records and the harvest numbers already there.

Checked in a test browser at phone size on Edgard's real field map and records, with made-up harvest numbers: fertilizer 28-0-0-8 against the fields
without it (whole farm and Columbia), against another fertilizer, and ripener after the spellings were joined: fields, acres, tons per acre, TRS, sugar
and the like-for-like line all matched a separate hand count from the raw records. Every kind of record opens; Show puts the fields on the map; fields
picked narrow it. Spanish and dark theme, burn with no day, Print map and the other checks from 2027-01-01.2 still pass. No script errors. Not seen
signed in on a real phone, and not with real mill numbers.
To go back: copy `index-2027-01-01.2.html` over `index.html`.

## Build 2027-01-01.2 (was live 1 Jan 2027): show a number on the map, field numbers and averages, a burn with no day, Print map on every layer

Takes the place of preview 2027-01-01.1 below (its link opens this one). Everything in 2027-01-01.1 is in here.

**Owner's word, 1 Jan:** select a number in the breakdown and "it will show you on the map, or any layer you have"; "select the fields that we burned but
I don't know the day it was"; Print map "can be of any section", of the page where it is zoomed in, with a breakdown of what it is showing; and "put the
field id on it with the block avg of that selected data set".

- **Show on the map.** Tap a number in **Variety breakdown** (885 in plant cane, a variety's total, a stubble's total), a line in **Numbers**, or a
  **color under the map**. The map shows only those fields: a yellow edge, the rest of the farm faded, zoomed to them, the page brought up to the map.
  A line under the map says what is showing, with its fields and acres: "Showing 885 · Plant cane · 10 fields · 146.3 ac".
  - **Show all** puts the map back where it was. Tapping the same number or color again does the same.
  - **Pick these fields** picks them, ready for Records, Burn, Compare or Variability.
  - Fields picked from a table stay while the layer changes (885 plant cane, then look at its TRS, then its fertilizer). One of them with nothing on
    the layer showing is white with the yellow edge. A color goes with its own layer and days, and clears when either changes.
  - Colors that can be tapped: Cut, Tons/ac, TRS, Sugar/ac, Brix, Juice pol, Fiber, Mill vs machine, Variety, Stubble, Burnt / green. Day cut,
    Harvesters and Records already had their own buttons. A field planted in strips shows only the strips of the variety picked.
  - On All farms the numbers are not tappable (the map there is the farms, not the fields).
- **The field's number on the map, and its average.** Every field shows its number. Under it, the field's average for the layer showing: tons per acre,
  TRS, sugar per acre, brix, pol, fiber, mill vs machine, the Yield map's average; its variety on Variety; PC, 1st, 2nd... on Stubble; the last day cut
  on Day cut. A field gets its label once it has room for it on the screen (measured across the middle of the field, so a field at a slant counts its
  real width): the number alone first, the average when that fits too. Zoom in and the small fields fill in. The Yield map's averages follow the same
  rule now (they were always written, one on top of the other when zoomed out).
- **Burn, day not known.** Pick the fields, **Burn**, then **Day not known**, **Save burn**. No date, time, weather or smoke is saved with it. The fields
  show as Burnt on Burnt / green and under Records > Burn ("No date"), and the Numbers by burnt / green count them. In the saved burns, the report and
  the CSV it reads "Day not known" and sorts by the day it was logged.
  - Fields already cut open on Trash mat (a burn today would be the trash). With Day not known it goes to **Standing cane**, since a burn some time
    back on a cut field was most likely the cane. Tap Trash mat if it was the trash: a trash burn does not mark the field burnt.
  - It keeps the harvest year it belongs to (January to June: last fall's), so it stays under that year once next year has burns of its own.
  - Edit it later to put the day in: turn Day not known off.
- **Print map, on every layer.** **More > Print map** (the Yield map keeps its own button). It prints what the map is zoomed to, the field numbers and
  averages as they show, the colors, the Showing line, and then Variety breakdown and Numbers for what is showing (the farm, the track, or the fields
  picked). The title line has the farm, the layer, the days, the track and the date. A wide map (a computer) prints sideways at the size on the screen;
  a tall one (a phone) prints upright and larger. Buttons and menus are left off. Dark theme prints light.
- **Fixed, found while testing: Sections with no signal.** When the sections could not be read, the layer asked again at once, without end, and the page
  stopped answering. It waits 15 seconds between tries now.
- No database changes. A burn with no day is one more entry in the same burn log document, with `noDay` and `season` on it.
- **Not built:** sprayers on the Live page (the owner's thought: Live is for active machines, sprayers may run through it later).

Checked in a test browser at computer size (1280 wide) and phone size, on Edgard's real field map and records with made-up harvest numbers and sign-in:
a color tapped (27 fields, 420.2 ac, the same as counted by hand from the numbers), a Variety breakdown number (885 plant cane: 146.3 ac in the table,
146.3 ac on the map), a Numbers line, Show all, Pick these fields, then Burn with Day not known through save, the Burnt / green map, Records, the saved
list, the report, the CSV, edit and save again; a dated burn still saves as before; every layer draws; Print map at both sizes, looked at as a PDF, and
the page as it was afterward; Spanish with the dark theme. No script errors. Not yet seen signed in on a phone or on paper, and the test had no
satellite picture under the fields.
To go back: copy `index-2026-12-31.4.html` over `index.html`. A burn saved with Day not known would read as a 1969 date on that older build until this one is back.

## Build 2027-01-01.1 (preview): Records on the map: the track picked, acres done and left, and the chemical order

**Owner's word, 1 Jan:** where nothing was put out, no buttons; in each section the acres applied and what is left, how much chemical was applied and how
much it takes to finish, for Harvest and Planting too; and when making a record, the tank mix makes the chemical order.

- **The track picked.** With a track picked, the product buttons under the map (Dry, 28-0-0-8, Lime...) and the kinds of work under Records show only what
  was done on that track. A track with none shows "Columbia · None: Fertilizer" and no buttons. Whole farm and Near me are as before. The acres under the
  map are the track's. The colors on the map do not change with the track.
- **The job, under the map in Records.** For the kind of work shown (and the product picked, for Fertilizer): acres done, acres left, a bar, and a line for
  each product with the amount put out and the amount to finish. Harvest, Planting, Burn and Tillage show acres done and left.
  - *Left* is ground of the same kind (cane, soybeans, or other: the kinds that work went on, 15% of its acres or more) with no record of it that year.
    For Harvest, the uncut part of a field counts too.
  - *To finish* is the same amount per acre as what is done so far. Amounts are the rate times the acres, in gallons, pounds or tons. A rate in % or
    oz per gallon has no amount (it needs the carrier volume).
  - Lime and gypsum go by soil test: they show acres and tons put out, and nothing as left.
  - **Show what is left** turns the fields left orange and the ones that have it gray. **Pick the fields left** picks them, ready for Records.
  - Once a kind of work has records in two years, each year has a button. It opens on the newest year.
- **Chemical order, in the record form.** With products and rates in (typed, or from **Use a tank mix**), the form shows each product's rate times the acres
  of the fields picked, and how many tanks when it came from a tank mix. It follows the acres and rates as they are typed. **Send** gives the list to copy
  (farm, acres, fields by track, tanks, each product). **Round up to nearest lb / gallon** is the same switch as on the Tank mix page. A tank mix product
  set by % now comes in as "1 %" (it came in as "0 oz").
- **Lime** (one product at many rates) colors in rate bands (0-1000, 1000-2000... lb per acre), not a color for every field's own average. Before, 10 fields
  had a color and the rest were gray "Other". A tap on a field still shows its own rate and tons.
- Acres under the map are the acres the record says when it is on one block (lime went on part of a field), else the field's acres.
- **Copy to clipboard** and **Save tank mix** had white words on a white button; they have the button color now.
- **Data (done 1 Jan 2027, no tables or functions changed):** 127 records added to `field_records` from the spreader's GPS logs: 124 lime and 3 gypsum for 2026
  (Edgard 52, Armant 54, Sweethome 21), `data.gpssrc` = `spreader-gps-2026`, signed "Spreader GPS". To take them out: delete the rows with that `gpssrc`.
  The 61 Edgard 28-0-0-8 records said 39.3 oz/acre; the unit is now gallons/acre (the sprayer was set to 39 gal/ac). The rows before are in `fix_backup`,
  note `liquid-28-0-0-8-oz-to-gallons-2027-01-01`.
- **Known, in the data:** Armant's gypsum records say 2,000 oz/acre (most likely pounds), so its amount reads in gallons. Edgard's Harvest shows 411 acres of
  cane with no harvest record. Product names spelled two ways ("Prowl h20", "Prowl h2o") are two lines; spaces and capitals do not matter.

Checked: the map's record functions run on the real records of all four farms, every track, kind of work and product (696 views, no bad numbers); the
chemical order on the three saved tank mixes (Ripner on 79.01 ac: 5.3 oz is 3 gal 34.8 oz); and the page itself at phone size, light and dark, English and
Spanish, on Edgard's real map and records with made-up sign-in: the job under the map, Show what is left, Pick the fields left, a record with a tank mix,
the order following typed acres and rates, Send, and a tap on a field. No script errors. Not yet seen signed in on a phone.
Preview: part of `index-2027-01-01.2.html` now.

## Build 2026-12-31.4 (was live 31 Dec 2026): Nucor in Left to harvest and ship

- Belmont - Nucor was missing from Left to harvest and ship (page and PDF) and from its All farms combined line, because its total acres to harvest was never typed in.
- A farm kept under another farm now shows there with its acres cut standing in for the total until a total is typed. Until then it shows 0 acres left.
- The same goes for the season projection and Sweethome's crew total. Nothing saved is changed. No database changes.

Checked by running the table on the 30 Dec numbers: Nucor 387.8 acres, 14,208.7 tons; all farms 9,289.8 acres, 371,518.6 tons. Preview: `index-2026-12-31.4.html`.
To go back: copy `index-2026-12-31.3.html` over `index.html`.

## Build 2026-12-31.3 (was live 31 Dec 2026): Records on the map

- **Records** is its own button on the Map, next to Field (it was a choice inside Field that only turned fields blue). Tap it and pick the kind of work:
  Fertilizer, Ripener, Herbicide, Insects, Burn, Planting, Tillage, Harvest or Other. Only the kinds a farm has show.
- **Fertilizer** colors by blend and rate, with strips where a field was split. When a farm has more than one pass (Dry, 28-0-0-8, Nachurs) each has a button under the map.
- **Everything else** colors by the last day it was done. **Burn** comes from the Burn log.
- **Tap a field** for its lines of that kind. **All records** opens the field's full list, where a record can be added.
- Two blocks with the same number (Welham 8, 63...): a record goes to the block whose acres it fits.
- **Data:** the 2026 dry fertilizer maps for Edgard Johnson (49 records) and Belmont Welham (58) are in `field_records` with `data.drysrc` = `johnson-map-2026`
  and `welham-map-2026`. `data.dry` holds each strip: code, acres, lb per acre, N-P-K-S-B-Zn and its shape (`g`). No tables or functions changed.

Checked at phone size on Edgard's and Belmont's own records, no script errors. To go back: copy `index-2026-12-31.2.html` over `index.html`.

## Build 2026-12-31.2 (was live 31 Dec 2026): graphs off the season reports for now

- Owner's word, 31 Dec: the graphs are off the Cane Track and Seasons PDFs, and the same graphs are off those two pages. Every table and number stays.
- One switch puts them back: `RPT_GRAPHS=true`. The Variability report keeps its own graphs (each has its own on/off choice there).

## Build 2026-12-31.1 (was live 31 Dec 2026): Maintenance for managers and crew

- **Managers** have Maintenance under Tools, for the farm they are on. **Crew** (the owner's group) have a Tools tab that opens Maintenance and nothing else.
  Crew mark checks, notes, parts and filter numbers; adding, renaming and removing machines stays with managers and administrators (on the page, not in the database).
- **Database (run 31 Dec 2026, `maintenance.sql`, also at the end of `schema.sql`):** new `maint_get`, `maint_save` and `_maint_ok`. Administrators: every farm in the
  group. Managers and crew: only the farm they are on. Other growers and mill accounts: none. No existing function was changed.
- A phone on the page asks only whether the list changed, not for all the Tools data again.

Checked in the database as each role with every change rolled back, and at phone size on made-up data in English and Spanish. To go back: copy
`index-2026-12-30.13.html` over `index.html`; the new functions can stay.

## Build 2026-12-30.13: Maintenance, filter list and quick add for parts

Takes the place of previews 2026-12-30.11 and .12 below (their links open this one).

- **Specs > Filters**, above the oils: each filter with its part number and + Parts. Tap a number to change it, or add another filter. Saved per machine and
  kept from year to year.
- 3520: engine oil RE509672 (parts sellers list it for the 3520 cane harvester) and hydraulic CB01505351 (Deere's store lists the 3520) are filled in. The rest are
  blank to type in: Deere's 3520 parts catalog splits filters by serial number, and most 3520 filter lists online are for the 3520 compact TRACTOR
  (M806419, MIU800645, RE68048, LVA13065): not for the harvester. 570 numbers are from Deere's CH570 parts guide.
- **Parts > Quick add:** Filters, Wear parts and Oils as buttons; tap again for one more. Add all filters adds the set once. On the 570 it leaves out the fuel filters
  (they depend on the engine), the air safety filter and the breather.
- Parts list: - and + for how many. The PDF lists the filters.
- No database changes. `maintenance.sql` still not run.

Checked at phone size on made-up data, English and Spanish, no script errors. Preview: `index-2026-12-30.13.html`. Live 30 Dec 2026 at the owner's word. To go back: copy `index-2026-12-30.10.html` over `index.html`.

## Build 2026-12-30.12 (preview): Maintenance, every part on its own line

Takes the place of preview 2026-12-30.11 below (its link opens this one).

- Safety first and Park and clean are off the list. The other 15 sections stay.
- Each check is broken down into its parts (243 to 247 lines on a 3520 on tracks). Each line has OK and Fix; tap its name for Parts ordered, Fixed, N/A and a note.
  All OK on a check marks only the lines still blank.
- Left and To fix show just those lines. The PDF lists every line.
- Fix: a tap on another button right after typing a note was lost.
- Nobody had marked anything on 2026-12-30.11 (checked in the database), so nothing had to be moved. No database changes. `maintenance.sql` still not run.

Checked at phone size on made-up data, English and Spanish, no script errors. Preview: `index-2026-12-30.12.html`.

## Build 2026-12-30.11 (preview): Tools > Maintenance, the harvester off-season checklist

Everything in 2026-12-30.10 below, plus:

- **Maintenance** in Farm tools. Each farm has its own machines, from its harvester list, and more can be added by name. A machine has a checklist
  (78 checks by area: OK, Needs work, N/A, then Parts ordered and Fixed, with a note, who and when), a parts list, and the numbers for its model.
- Edgard's A (09) and B12 (12) are set as 3520s on tracks. The others ask for the model and tracks or wheels once.
- 3520 numbers are from repair manual TM100419, 570 numbers from Deere's CH570 parts guide. Where the 3520 manual gives two torques it says to ask the dealer.
- A new list starts each December for the next harvest; old ones stay. Marks wait on the phone with no signal. Share or view a PDF. English and Spanish.
- Saved in `tools/maint-<farm>`, one key per check, so two people can mark at once. The owner's group only (`S.home`).
- **Administrators only** until `maintenance.sql` is run: it lets a farm's manager read and save that farm's list. Not run yet. Crew do not have the Tools tab.

Checked at phone size on made-up data, not signed in to the live site: admin, manager (allowed and not), crew and another grower's admin; no signal then
signal; three farms kept apart; PDF; English and Spanish; no script errors. Preview: `index-2026-12-30.11.html`.

## Build 2026-12-30.10 (live 30 Dec 2026): a field with variety rows shows each variety's own tons per acre

Everything in 2026-12-30.9 below, plus:

- **Variety breakdown and Numbers by variety** gave every variety of a mixed field the field's own tons per acre (Field 82: 804, 267 and 885
  all 40.7). The rows were splitting the acres, but the tons were only split by variety where the wagons had paths, and a field cut before
  the wagons had paths has none. Now the season's yield map (the recorders' rows, the same one Sections reads) says what each variety's rows
  made, and the field's mill tons are shared out in that proportion. Field 82 on 30 Dec: 804 38.3, 267 44.4, 885 39.2, whole field still
  40.7 t/ac on 16.0 ac and 649.4 tons. The field's total, the farm's total and every stubble column's total are unchanged; only the split
  between the varieties moves (farm: 804 40.7 → 38.3, 267 41.1 → 41.5, 306 53.3 → 52.3, 803 29.6 → 31.9).
- The yield map is read once, when a field with variety rows is on the Map page (Edgard only, the owner's group), and again after half an
  hour so a field cut today splits too. "Reading the yield map to split the varieties…" shows on the card until it is in. A field with no
  recorder rows in it (Johnson 44 today) keeps the even split, as before.
- A field that is partly cut: a variety not cut yet no longer stops the cut ones from showing their own tons per acre.
- **To do when the recorder goes live to all accounts (owner's word, 30 Dec):** variety rows and this split go to every farm and every
  account then. Today they are the owner's group only (`S.home`), and only Edgard has row counts.
- Sections → Variety shows the recorder's own tons per acre (804 40.1, 267 46.5, 885 41.0); Variety breakdown shows the same split scaled to
  the mill's tons. No new rules for counting tons; TRS stays the field's TRS unless the wagons say otherwise.

Checked with the yield map as it is on 30 Dec (2,474 passes, 70,574 points): all seven Columbia fields with rows split (69, 94, 95, 99, 44,
47, 82); totals the same as 2026-12-30.9 for admin and crew; whole-farm split 0.09 s; page redraw 0.05 s; scroll stays put when the yield map
arrives; one read, one more after 31 minutes; no script errors (admin English, crew Spanish); Sections, strips and map speed as before.

## Build 2026-12-30.9 (was live 30 Dec 2026): type the rows of a section, drag the box itself, Here

Everything in 2026-12-30.8 below, plus, in the bar that shows while a section (strip or square) is being marked on the Map:

- **Rows is a box to type in.** Where the word "Rows" sat between − and +, the number of rows now shows and can be typed (1 to 999; rows are 70 in).
  The section changes as the number is typed, the bar stays above the phone's keyboard, and − and + still work. A side that sits on the field's
  edge stays on the edge when the rows change (it grows into the field); a section in the middle of a field grows both ways as before.
  Dragging a side still changes the rows, and the typed number follows it.
- **Drag the box itself.** A finger anywhere on the section moves it, not only the yellow button in its middle (which is still there). It snaps to
  the field's edge and keeps its ends on the boundary the same way. A second finger on the map puts the box back and zooms the map (a pinch).
  A tap on the box no longer picks the field under it.
- **Here.** A new button puts the section on the spot where the phone is: across the rows for a full-length strip, centered on you for a short
  strip or a square. It says "You are not in this field." and leaves the box alone when you are somewhere else. While a section is being
  marked, the blue "You" dot on the map follows the phone (only when the phone already shares its place, or after Here is tapped; it stops when
  the section is saved or cancelled). A phone's place is good to about 10 to 15 ft, two or three rows, so Here gets the box close and the drag
  or the typed rows finish it. The notice shows how good the fix was ("± 13 ft").
- "Full length" moved down beside Left edge and Right edge so the first row fits. Spanish for the new words.
- Nothing else changed: sections save to the same place (`tools/sections-<farm>`), in the same shape, and only admins of the farm's own group save.

Checked on Edgard's fields at phone size: typed 20 → 20 rows, same typing box kept; on the left edge typed 35 → still on the edge; box dragged by
mouse and by finger moves the section and not the map; Here puts the phone's spot 0.0 rows from the middle; away from the field leaves it;
save writes one `db_set`; square typed 10 → 10 rows; pinch puts it back; side drag 40 → 63 rows shown in the box; no script errors as admin
(English, Spanish) and crew (Spanish); strip math, variety rows, map speed (0.2 s) the same as 2026-12-30.8.

## Build 2026-12-30.8 (was live 30 Dec 2026): the notice is a banner on top, swipe it away

Everything in 2026-12-30.7 below, plus:

- **Notices** ("Truck 184 loaded at 6:43 AM ... Undo", Saved, and the rest) were a box over the bottom tabs. It was only half the screen wide, so
  its words stacked six lines tall and covered the tabs and the truck numbers. Now a banner across the top of the screen, two lines at most on a phone,
  with Undo where it was.
- **Swipe it away** to the left, the right or up, or tap its x. It still goes by itself (9 seconds with Undo, 3 without).
- No database changes. Spanish: no new words.

## Build 2026-12-30.7 (live as part of 2026-12-30.8): Live by variety rows, one end-of-day card

- **Live:** a field with variety rows (Columbia 82) counted under its joined name "804 / 267 / 885" in Variety today. Each wagon's tons there now go to
  the variety its recorder was in (the CM5 box switches by the rows), else they are shared by the acres of each variety's rows. Totals do not change.
- **Board:** with quota made and full wagons waiting, two cards one under the other each asked today or tomorrow. They are one card now: the same
  two choices and the same buttons (trucks sent from now on; the full wagons).
- No database changes. Spanish: no new words.

Data cleaned on 30 Dec 2026 (old rows kept in `fix_backup`): the unused second copy of Armant truck 224 (no loads on it), and 3 field records that
were exact copies of another (Columbia 70, Poonie 9 and 15). The other "doubled" Yote records are separate blocks of a field (A, B, C, D) and stay.

## Build 2026-12-30.6 (live 30 Dec 2026): checkup of the whole site

**Old preview links:** every older `index-<build>.html` now opens the live page (they were whole copies of old builds, with their old rules). Each old build is still in the git history: `git show <commit>:index.html`. To go back a build, copy that file over `index.html`.

Everything in 2026-12-30.5 below (larger map, the map freeze fix), plus what a pass over every page, role and link turned up.
Checked: every database call the page makes exists with the same inputs (99 of 99); no button without a handler; every tab opened and its
buttons tapped as administrator, manager and crew, English and Spanish, at phone size, on copies of Edgard's data: no script errors.

- **Fix, data use:** the tools list (Season, burn log, tank mixes, sections) is over 1 MB for Edgard, because each burn keeps a picture of its
  smoke map. It was sent whole on every read: every 8 seconds on Season and Tools, and for each Sections or variety rows read. The phone now
  keeps the last copy and the database answers a few bytes when nothing changed (`db_list_if`, as the Board already does).
- **Fix:** Setup > Mill start dates ran off the right side of a phone (Set and Clear could not be reached). The row wraps now.
- **Fix:** Live > Show on map only filled the search box under the map. It now picks the field on the map and goes to it.
- **Fix, links:** the short addresses `#tools`, `#mill`, `#report`, `#farm`, `#all`, `#cane`, `#more`, `#trucks` opened the Board. They open their page.
- **Fix, links:** a preview page checked only its own file for a newer build, so a phone left on an old preview kept its old rules for good.
  A preview now looks at the live page and goes there once the live build is the same or newer.
  `index-2026-12-30.1.html` and `.2.html` (links sent on 30 Dec, since removed) open the live page instead of an error.
- **Duplicates:** with a field map, the Setup card no longer lists the old typed-in tracks and varieties (the pickers use the map; Edgard's list
  held mixes like "299-804"). Leads can open them under "Old typed-in tracks and varieties (not used)". Crew see only the note.
  A variety code takes a typed long name only when that name has letters in it ("L 01-299"), never a typed mix.
- **Duplicates:** Season showed the same number as Avg TRS and Avg lb sugar per ton (at 100% liquidation): shown once. Total tons hauled has commas.
- **Names:** the field bar said Record and More for the pages the sheet calls Records and Harvest: one name each.
- **Spanish:** the Map legend, the export card and "by cane variety" were left in English for crew. Mill reports and Season (manager pages)
  still have English text in Spanish.
- No database changes.

Not changed, for the owner to decide (found in the data): 3 people with more than one account, Armant truck 224 on the roster twice,
176 field records doubled by the 19 Dec Yote import, 22 trucks tapped twice within 5 minutes this season (Sweethome, Armant),
23 older preview builds still served under their own addresses.

## Build 2026-12-30.5 (live as part of 2026-12-30.6): larger map, buttons condensed; map freeze fixed

- **Map page:** two short rows over the map in place of seven. Harvest, Machine, Quality and Field each drop their own maps over the map; under them the days, the track (Whole farm) and More (All farms, Burns, Export / Import). Picking a map now takes a tap on the group and a tap on the map; the group no longer switches the map by itself. The map fills the rest of the screen, with the colors right under it.
- **Fix:** in 2026-12-30.4 the variety names of the mixed fields were read from every load again for every spot, so the Edgard map could freeze for several seconds (8.5 s in the test, now 0.2 s). Same numbers.

## Build 2026-12-30.4 (live 30 Dec 2026): Sections and variety rows

New in .4:

- **Variety rows.** A field listed with several varieties (Columbia 82, "804 / 267 / 885") is one shape on the Yote map. The rows given for the CM5 box on 21 Dec 2026 now split Columbia 44, 47, 69, 82, 94, 95, 99 and Johnson 44 on the Variety map, in Variety breakdown and Numbers, and in Sections > Variety. Rows are counted the way the CM5 does (VarietyRows.h). Changes are saved in `tools/varrows-<farm>`; administrators can put in or change rows at Sections > Variety. The field's total tons and acres do not change: its tons and TRS are shared by the wagons' paths where they reach every variety, else by acres. Fields drawn in more than one block (Belmont Model 235) are not handled yet.
- **One section through several fields.** Pick fields in a line, Sections > One section through all. Only ground inside each field's boundary counts; the turn rows between are left out.

The .3 link opens this same build.


New in .3: tap a section on the Sections layer to open it; Delete in the edit bar (tap twice); Left edge / Right edge start a section on the field boundary, and one let go near a side snaps to it. 

New in .2: strips and squares are cut to the field boundary; a strip end goes out to the boundary once a corner touches it, and refits as it is moved or widened; new **Sections** map layer (Map > Field) shows every section on the farm with its tons per acre. 

Map > tap a field > **Sections**. Mark strips (along the rows, whole length, snap to whole rows) or squares that stretch from the corners.
Compare by **Section** (against each other and the rest of the field), **Variety** (from the field map, or set on a section) or **Spray** (cane with a product against cane without; a record can be tied to one section as "Only here" or "Not here").

- Saved in `tools/sections-<farm>`. Administrators save; everyone else on the home farms can view and compare. No database change.
- Tons per acre: average of the recorders' yield points inside. Where there are none, worked from wagon tons and paths and marked `*`.
- TRS, brix, pol, fiber: core-sampled trucks, weighted by each wagon's path inside. One sample covers 3 wagons, so small sections are only a hint.

## Build 2026-12-29.2: Juice pol on the wagons and through the variability report (live)

- Map, Harvest, **Wagons**: two buttons, TRS or **Juice pol**, color each wagon by its truck. Tap a wagon for its pol.
- Pol in each field's wagon list and total, the wagons of several fields, Machine and mill, and Variability (lowest to highest pol, and every truck).
- Core-sampled trucks only; the other wagons are gray. No database changes. Spanish: all new words.
- **Live** as `index.html` on 29 Dec 2026. To go back: `index-2026-12-28.4.html`.

## Build 2026-12-29.1: Juice pol everywhere (preview)

- Map, Quality, **Juice pol**: fields colored by pol. Also in the Yield map and field map colors, field numbers, Compare, the Quality breakdown, graphs, the field report, the truck lists, the daily and season report, and every export.
- Pol comes from the mill reports, core-sampled trucks only, tons-weighted the same way as brix. It was already saved on the loads since 13 Nov 2026, so nothing has to be uploaded again.
- Built on 28.4, so the truck line change stays.
- No database changes. Spanish: all new words. Went live with 29.2.

## Build 2026-12-28.4: a truck tapped into line needs no second tap (live)

- A truck gets in line only when somebody taps its number, and that tap says it is here. So when the truck ahead is sent, the first
  truck in line **starts loading by itself**. Changes 2026-12-26.2, which wanted Load now tapped again.
- A truck nobody tapped still never loads. **Load now** stays, for when nothing is loading or to take a truck out of turn.
- "Picked by" is the person who tapped it into line, not the phone that sent the truck ahead. It waits if another truck is already
  loading for that machine, or if it has no mill picked.
- Every farm. English and Spanish. No database changes. Every phone has to reload. Preview: `index-2026-12-28.4.html`. **Live** as `index.html` on 28 Dec 2026.

## Build 2026-12-28.3: whole-season yield map draws every row

- The Yield map, Which machine and field maps broke a row wherever two points were over 25 m apart. A long season is thinned, so most rows of Harvester A and B on Edgard stopped drawing. The gap now follows each path's own spacing (25 to 60 m).
- 28 Dec 2026: the nine uploaded Edgard yield files (Johnson, Columbia) were also copied into `edge_tracks` as records `U000001`-`U000008`, so they show in the Edge 101 live layer. To undo: delete `edge_tracks` rows of that farm with rec like 'U%'.
- Live 28 Dec 2026.

## Build 2026-12-28.2: Burnt / green by the row

- Burnt / green map: where the harvester card shows both, the actual rows are drawn, orange burnt and green green. Hover or tap shows the acres of each.
- Rows come from `bgRows` on the harvest record (straight passes, half-meter steps from a corner). Added 28 Dec 2026 to 13 closed records: Belmont 21, 38/39, 43, 44, 57, 243; Edgard 78, 79. Old records are in `fix_backup`, note `burnt-green-rows-2026-12-28`.
- Fields with no card rows stay one color. Live 28 Dec 2026.

## Build 2026-12-28.1: Burnt / green map (preview)

- Map, Field, **Burnt / green** (it was Burned). Four colors: burnt, green, some of each, and cut but not known.
- Uses the Burn log and the harvesters' own burnt tons. Before, a field cut with no burn logged only said "no burn logged".
- Some of each: 15% or more of the field's recorder tons were cut each way. Recorder data counts from 26 Nov 2026 on.
- The Breakdown under the map uses the same four groups. No database changes. Spanish: all new words.
- Went live with 28.2.

## Build 2026-12-27.1: Variety breakdown on the Map

- **Variety breakdown** under the map: variety down the side, stubble across, tons per acre with the acres cut under it, and totals
  both ways. It opens by itself, on **All farms**, on **one farm**, on **one track**, or on the fields picked.
- Follows Today, 3 days, 7 days and Season. Same fields, acres and tons rules as Numbers: tons per acre count only fields with
  weighed tons. A field with more than one variety counts under its largest one, and the card says how many.
- On All farms the loads are read one farm after another, so the table fills in as they come.
- **Mill report weather:** a freeze (32° or less) shows on the day it froze. The days after say "froze in the week before". Before, the
  day of the freeze said nothing and the next day read as if it froze then.
- No database changes. Spanish: all new words. Preview: `index-2026-12-27.1.html`.
- **Live** as `index.html` on 27 Dec 2026.

## Build 2026-12-26.2: a truck loads only when somebody taps it (live)

- Built on 2026-12-26.1. **A truck in line no longer starts loading by itself** when the truck ahead is sent. It stays in line until somebody
  taps **Load now** on it. Before, the phone that sent the truck ahead moved it up, and the Board showed that phone's name as "picked by".
- When no truck is loading and one is in line, a yellow note says "Truck 237 is next in line. Tap Load now when it starts loading", with the button.
- Wagons that come in while no truck is loading wait on the line and go in, oldest first, when a truck is tapped. A full truck still sends itself.
- Every farm. English and Spanish. No database changes. Every phone has to reload: one still on the old page moves the next truck up as before.
- Preview: `index-2026-12-26.2.html`. **Live** as `index.html` on 26 Dec 2026.

## Build 2026-12-26.1: words you can read on the Board in dark mode (live)

- Built on 2026-12-24.2. **Looks only.** The light cards on the Board (Wagons waiting, "Came in, but on no truck", "Left out today", the
  truck being loaded, the yellow and red notes) had pale words on a pale card when the phone was in dark mode. The words are dark now, and
  the grey buttons on those cards are white with dark words. Phones in light mode look the same as before.
- No database changes. Preview: `index-2026-12-26.1.html`. **Live** as `index.html` on 26 Dec 2026.

## Build 2026-12-24.2: a roomier top bar (live)

- Built on 2026-12-24.1 (home screen icon). **Looks only**: nothing in how it works is changed.
- **Farm picker up top, on every tab.** "Farm you are viewing" is now a green pill in the dark green bar, on the same line as the
  logo, instead of its own row under the tabs. It shows on every tab (Board, Map, Live, Daily, Mill, Season, Tools, Setup, Your
  details), so you always see which farm you are on. On the Map, picking a farm opens it on the map ("All farms" shows them all);
  on Daily and All farms, "All farms" works as before. Who sees it is unchanged: administrators with more than one farm. Everyone
  else sees their farm's name next to the date.
- **No name in the top bar.** Your name button is now a small person button (it still opens Your details). Someone who has not set a
  name yet still sees "Set up your name".
- **Language moved.** The Español / English button is off the top bar once you are signed in. Pick the language on Your details
  (everyone) or Settings (the owner's account). The sign-in screen still has the button.
- "Make this my main farm" is a small yellow ☆ next to the picker, only when the farm you are on is not your main farm.
- The date line no longer repeats the farm name when the picker shows. The old row under the tabs is gone, so the page starts higher.
- On a small phone (360 px wide) with the ☆ showing, a long farm name like Sweethome is cut short in the pill; it reads in full
  once the ☆ is gone or on a larger phone.
- No database changes. Preview: `index-2026-12-24.2.html`. **Live** as `index.html` on 24 Dec 2026.

## Build 2026-12-24.1: CaneTrax icon on the phone's home screen (live)

- "Add to Home Screen" now puts the CaneTrax cane on the phone's home screen (dark green square, light green cane), named
  "CaneTrax". The browser tab gets the same little cane.
- New files: `apple-touch-icon.png` (iPhone), `icon-192.png` and `icon-512.png` with `manifest.webmanifest` (Android), and
  `favicon-32.png` (browser tab). Four lines added at the top of the page point to them. Nothing else in the app is changed.
- The app still opens in the phone's browser as before (not a separate full-screen app), so PDFs, downloads and sign-in work the same.
- No database changes. Preview: `index-2026-12-24.1.html`. **Live** as `index.html` on 24 Dec 2026.

## Build 2026-12-23.7: the name CaneTrax (preview)

- "Cane Truck Log" is now "CaneTrax" on the browser tab, the foot of every PDF, the scale connection sheet, the backup file's name and
  messages, and the "new version" bar (English and Spanish).
- **Kept on purpose:** the mark inside a backup file (`app:"Cane Truck Log backup"`), so older backups still restore; the names the
  settings are saved under on each phone, so nobody is signed out; the web address; and "truck log" where it means the log itself.
- No database changes. Preview: `index-2026-12-23.7.html`. **Live** as `index.html` on 23 Dec 2026.

## Build 2026-12-23.6: CaneTrax look (preview)

- Built on 2026-12-23.5, so it also has that build's Live change. **Looks only**: nothing in how it works is changed.
- The top band is the logo's dark green with the CaneTrax logo in it (drawn in the page, no picture file). The tab you are on is
  the logo's light green. Main buttons, page color and lines moved to the same greens, day and night screens.
- Status and mill colors are as before (blue waiting, green loaded, each mill's own color).
- The words "Cane Truck Log" on reports, PDFs, backups and the browser tab are not changed yet.
- No database changes. No new words, so nothing new for Spanish. Checked at the sign-in page and tabs, phone and wide, day and
  night; not checked signed in. Preview: `index-2026-12-23.6.html`.
- **Live** as `index.html` on 23 Dec 2026, with 23.5 in it. The build before it is kept as `index-2026-12-23.4.html`.

## Build 2026-12-23.5: Live shows the running numbers only while the machine is on

- Built on 2026-12-23.4. **Live**: Last hour, Throughput, Fuel (gal/hr), Fan and Speed show only while the machine is running. With it
  off, the card shows the day's totals (Tons, Acres, T/ac, Fuel used, Time today) and "Key off, last heard 12:59 PM".
- Off = its recorder has not been heard for 10 minutes (the same rule as the Board's "Not active"), or it is down for repair. A
  machine cutting with no signal shows as off too, until it is heard again. A machine with no recorder shows as before.
- On the Today card, Last hour shows while any machine is on.
- No database changes. Spanish: Llave apagada, última señal. Preview: `index-2026-12-23.5.html`.

## Build 2026-12-23.4: each machine's time of the day (cutting, turning, stopped)

- Built on 2026-12-23.3. **Live**: under each machine, "Time today (key on, field open): cutting 4h 45m (76%) · turning 3m (1%) ·
  stopped 1h 27m (23%)", the recorder's own line from its Today tab. With more than one machine sending it, the machines
  together on the Today card.
- **Daily report**: the same line in each machine's card. **Day to day** and **Harvest to date**: a Machine time block, the days
  shown added up, a machine a line and the machines together.
- **Needs two things**, and shows nothing until both are there (nothing else changes): the machine on recorder firmware v0.5.3.3
  (CM5 Field System v1.9.22), which sends its time with every wagon, and `machine-time.sql` on the database.
- **Database: `machine-time.sql`** (not on yet when this build was made). One new table (`mach_time`, a row a machine a day),
  two functions (`_mach_time_put`, `mach_time`) and one line in `edge_report` that takes the time in. `edge_report` as it was
  is kept in `fix_backup` first. Safe to run again.
- Tested by running the new part on made-up numbers. Not opened in a browser, and not tried against the database.
- Spanish: Tiempo hoy, cortando, girando, parada, Tiempo de las máquinas. Preview: `index-2026-12-23.4.html`.

## Build 2026-12-23.3: start and finish of each day, and rain beside TRS and tons, on Daily

- **Start, Finish and Hours** (first and last truck loaded) in all three reports: the Daily report, each row of Day to day and of
  Harvest to date. Day to day and Harvest to date also show the average start, finish and hours. A day with 1 or 2 trucks, and
  today until it is over, are left out of the average finish and hours.
- **Rain, TRS and tons**, in Day to day and Harvest to date. Each day: the rain on the cane (from the last truck the day before to
  the last truck that day), how much fell while loading, TRS, tons a truck and sugar a truck (tons x TRS). Above it, dry days
  against days with 0.25 in or more on the cane and against the 3 days after. Follows the Mill, Track and Field picked.
- Rain totals are NOAA radar (Iowa Environmental Mesonet), the hours are Open-Meteo, as in the mill reports' weather. Today is
  Open-Meteo only until the day is over.
- Tested on Edgard's mill reports (38 days) with made-up rain hours. The real rain services were not reached from the test.
- No database changes. Spanish for every new label. Preview: `index-2026-12-23.3.html`. **Live** as `index.html` on 23 Dec 2026.

## Build 2026-12-23.2: Live shows the acres, tons per acre and fuel of the day

- Built on 2026-12-23.1. **Acres** and **T/ac** on Live, for each machine and for the farm, are what was cut today. Each field keeps
  the acres and recorder tons it had when the day started, and today is what was added since. T/ac uses the recorder's own tons on
  those acres, so the wagon being filled counts on both sides. Until `live-day.sql` is on, the acres go by the share of the
  field's tons cut today, as in 2026-12-23.1.
- **Fuel used**: gallons today and gallons per acre, for the machines that send fuel with their wagons (the CM5 box, and the 570 from recorder firmware v0.5.1.7b). Needs `live-day.sql`.
- Tested by running the changed part on made-up and real numbers of 23 Dec. Spanish: Combustible usado.
- Preview: `index-2026-12-23.2.html`. **Live** as `index.html` on 23 Dec 2026 (with `live-day.sql` on).

## Build 2026-12-23.1: Live shows acres when a record stays open over several days

- **Acres and T/ac on Live** went blank once a record had been open for more than a day: Live only counted fields opened
  or closed today, and Columbia 81 to 84 have been open in one record since 20 Dec (harvester A) and 21 Dec (harvester 12).
  A field opened on an earlier day now counts its acres by the share of its tons cut today (from today's wagons), the
  same rule the Map uses for a few days. A field opened today counts all of its acres, as before.
- Tested by running the changed part on the numbers of 23 Dec, 10:50: harvester A 8.2 acres on 368.8 t, harvester 12
  10.6 acres on 458.4 t (before: no acres). Not opened in a browser before sending.
- No database changes. Spanish: no new words. Preview: `index-2026-12-23.1.html`.

## Build 2026-12-22.3: the CM5 box's acres count

- **Acres cut from the CM5 box** (harvester 12) count the same as every other recorder's: on the Map (acres cut, tons per
  acre, Numbers), a field's details and Live. Before, they came in but were not used, so a field both machines were
  cutting had both machines' tons over one machine's acres.
- **Fields cut together in one record** (Columbia 81 to 84) each count what the machines have cut so far, until the record is
  closed or 90% is cut. Before, moving over to the next field counted all of the one just left.
- No database changes. Spanish: no new words. Preview: `index-2026-12-22.3.html`. **Live** as `index.html` on 22 Dec 2026.

## Build 2026-12-22.2: one set of Map buttons with the days, a Harvesters layer, rows cut twice

- **One set of buttons on the Map**, the ones over the map (Harvest, Machine, Quality, Field). The Breakdown card under
  the map with its own buttons is gone. Its table is now **Numbers**, closed until tapped, and follows the map picked:
  by machine on Harvesters, by stubble or burned on those maps, else by variety.
- **Today, 3 days, 7 days, Season** under those buttons, for every map and for Numbers. A few days picked zooms the map to
  what was cut then. Acres are each field's share of its tons cut on those days; trucks the mill has not weighed yet count
  their recorder tons. (Day cut keeps its own days; Records and Mill vs machine are the whole harvest. The 30 days choice is gone.)
- **The buttons over the map wrap on a phone**, so every choice shows without sliding sideways.
- **Harvesters** (was Which machine), next to Cut: each row in the color of the machine that cut it, with its wagons and tons.
  Tap a machine to see only its rows. Before, the day buttons did not change the rows shown.
- **A row cut twice on the yield map** (cut high, then gone back over): the second pass adds to the first instead of
  covering it with a very low reading. Points sent twice are counted once.
- **Two blocks with one field number** (Welham 66: 299 and 885, two miles apart): only the block the machines cut counts and
  is colored, with its own acres, variety and stubble. More than 90 t/ac (loads on the wrong field) shows no tons per acre.
- No database changes. Preview: `index-2026-12-22.2.html`. Spanish: all new words.
- **Live** as `index.html` on 22 Dec 2026.

## Build 2026-12-22.1: Start next day

- **Start next day** button on the Board, beside *Start fresh* (admin and manager). The line still
  carries over to the next day by itself: this is only for a morning when it is not right.
- **Tap the wagons still loaded from yesterday**, or **type a wagon number**. If the wagon is already on
  a truck, it says which truck and when. If both machines have that number, both show. If the recorder
  never sent it, add it by hand for its machine (it goes on the line as a hand wagon, with no number or tons).
- Then *Start the day with N wagons*: those stay on the line, oldest first, and every other wagon comes
  off the Board. Trucks already sent stay on the log. **Undo** puts it all back for 3 hours.
- Database: `next-day.sql` (already run on 22 Dec 2026). Adds `wag_next_info` and `wag_next_day`, and one
  step in `wag_undo_last`.
- Includes the PDF changes of build 2026-12-21.3.
- Preview: `index-2026-12-22.1.html`. Spanish: all new words.
- **Live** as `index.html` on 22 Dec 2026.

## Build 2026-12-21.3: the Cane Track PDF in reading order, tables kept whole

- **New order** of the Cane Track (Season) PDF: *Season to date* (now with that heading, then the
  grower share), *Left to harvest and ship*, *Last week* with *Results since … to …* under it, the
  *Running average* by checkpoint, then the crew tables and the charts. Before, the crew tables sat
  between the season table and the week, and *Left to harvest* came after the week.
- **Left to harvest and ship** columns in three groups: what is done (*Acres cut*, *Tons hauled*, a new
  *Tons/acre so far* = tons hauled / acres cut), what is left (*Acres left*, *Est. tons/acre left*,
  *Est. tons left*), then the finish (*Projected total tons*, *Finish tons/acre*, *Finish lb sugar/acre*).
- **Tables are not split over two pages** (every PDF): a heading, its notes and its whole table go
  to the next page together when they do not fit at the bottom of this one. A table longer than a
  page still runs on, with its header repeated.
- Preview: `index-2026-12-21.3.html`. Spanish: no new words (the PDF is in English).

## Build 2026-12-21.2: the week's mill tons match the two checkpoints

- **Last week in the Season report** (and its PDF): the week's tons and TRS come from the mill's
  year-to-date totals, and now the start of that window is the same checkpoint the row uses (the last
  one at least 6 days back), so the week = the newest year total minus the year total at that
  checkpoint. Before, the mill window started 7 days before the newest point; with today's live
  numbers as the newest point, the mill window (14–21 Dec) and the row (13–20 Dec) did not line up,
  and Sweethome's week did not match its two checkpoints (49,822.46 t on 13 Dec, 56,775.31 t on 20 Dec:
  the week is 6,952.85 t).
- Preview: `index-2026-12-21.2.html`. Spanish: no new words.
- **Live** as `index.html` on 21 Dec 2026.

## Build 2026-12-21.1: trailer numbers and the hauling setup questions

- **Trailer numbers** (off unless turned on). Settings → each farm → *Trailer numbers*: Off,
  *Trailer number on each truck*, or *Tractor wagon number*. When on, the Board has a
  **Trailer numbers** button: type the number each truck is pulling now. It shows under the
  truck number, goes on every load until it is changed, can be fixed in Edit load, and is a
  column in both CSV exports and the Edge 101 truck log.
- **Hauling setup** for a new grower. The first time a grower's lead opens the Board, it asks:
  trucks or tractors pulling wagons; whether trailers (or wagons) change trip to trip; field
  wagons per truck; whether cane is piled on the ground (recorded only, pile tracking comes
  later). Saved on the farm as `haul`. It can be opened again from the Trailer numbers sheet.
- Server (already live): `db_update` lets a manager save `haul`; `_edge_log_truck` sends `trailer`.

## Build 2026-12-20.1: Day cut on the map
- **Map > Harvest > Day cut** (new): each field colored by the last day it was cut. The 7 newest harvest days each have their
  own color; older cut fields are grey, fields not cut yet are white. Hold a finger on a field for the days it was cut.
- Tap a day chip to see only that day's fields. On your own farms the lines show **where each machine cut that day**
  (each wagon's path, in the machine's color), with how many wagons each machine made. Paths need the recorder's position;
  a day without positions says so.
- Spanish for the new words.

## Build 2026-12-19.4: delete a mill report; upload them all at once, copies are skipped
Edgard, 17 Dec: Lafourche printed the day's receipt a second time under account 03 WEBRE & BECNEL with the same 35 COLUMBIA
receipts. Uploaded, it went on the trucks too, and every truck that day counted double (ticket 31154: 57.98 t instead of 28.99).
- **Mill reports › Details › Delete this report** (tap twice). The report's tons and TRS come back off every truck it was put on:
  a truck the mill split over tracts keeps the other reports' shares, a truck with only this report goes back to what it had.
  The report goes, and its PDF when no other report uses it. Everything it changes is saved in `fix_backup` first.
  Administrators, and managers on their own farm.
- **Upload mill reports (PDF): pick one or all of them at once.** Each goes to its own day as before ("Reading 3 / 8" while it works).
  **A report with the same loads as one already in (every receipt with the same tons) is not added:** "17 Dec WEBRE & BECNEL: the
  same loads as the report already in for COLUMBIA, so it was not added. If this one is the right account, delete the other report
  and upload this one again." A load the mill really splits over tracts has other tons on each report, so it still adds. The same
  check runs on reports that come in by email.
- **Database:** new `_mr_sig`, `mill_report_delete`; `_mr_apply` has the copy check (its old version is in fix_backup 925).
- Spanish for the new words. Carries 19.1 to 19.3.
- **Live** as `index.html` (19 Dec, 10:45). The database parts were set up the same morning.

## Build 2026-12-19.3: a truck can't be sent twice; a deleted load gives its wagons back
Edgard, 19 Dec at 8:26: truck 398 was picked again right after it left and sent a second time. The extra load was deleted,
and its three waiting wagons (A #678, B12 #151, B12 #152) went with it, so the next trucks took newer wagons first.
- **Server (already live, no SQL to run):** a truck that left in the last 30 minutes can't be picked to load or sent again.
  The phone says "Truck 398 left at 8:26. Pick the truck that is here." (a second send shows "Not saved: truck 398 (8:26) already has …").
  The waiting line never fills a truck that already left.
- **Delete this load:** a load deleted within 6 hours of being sent puts its Edge 101 wagons back (in the truck loading now, else
  the waiting line, else Not placed), unless they are already on another load. Wagons taken off by hand stay off. Every deleted
  load is kept in `fix_backup`.
- Loads typed in later for an earlier time, backfilled and late-added loads are not checked. Spanish for the new words.

## Build 2026-12-19.2: burns and fuel in the Variability report
- **Burns** (new part, on by default): every burn in the Burn log for the report's fields: when, field, standing cane or trash, acres, weather (temp, humidity, wind), the day it was cut after, and the notes.
- **Machine & fuel** (new part, your farms only): for each field, tons per hour, fuel gallons per ton and fan rpm, and the fields together. Only harvesters that send fuel count (now the CM5 box on B12), the last 30 days.
- Both can be turned off under "In the PDF" like the other parts. Spanish for the new words.

## Build 2026-12-19.1: one field gets Variability and Compare; Zoom out
- **The bar under the map** now has **Variability** and **Compare** on top, and Record, Burn, More under them. Both work with one field picked.
- **Compare with one field** sets it against the average of the cut fields with weighed tons: its own variety, and the whole farm (the farm line is left off when it is the same fields). Two or more fields compare side by side as before.
- **Zoom out.** If the page gets pinched in so far that the map fills the screen, a dark **Zoom out** button shows near the top; tap it and the page goes back to normal size. Double-tap no longer zooms the page (pinch still does).
- Spanish for the new words. Carries 18.1 (loading spot and wagon order).

## Build 2026-12-18.1: wagons line up by when they reach the trucks
With one machine close to the trucks and one far, the order the wagons were let go is not the order they get to the trucks. Now the app works out how long each wagon takes and lines them up by when they arrive. The crew still only taps the truck that shows up.
- **Board › Wagons waiting › 📍 Trucks load here.** A satellite map opens with a pin (on the saved spot, or on the field being cut). Drag the pin to where the trucks load, or tap the map there, then **Save**. **Where I am** jumps the pin to the phone's location. Open it again whenever the trucks move. Only Edgard and Belmont see it, and only you and your own crew.
- **How the time is figured:** from where the wagon was let go, it goes on the way the machine was heading to the first field edge it reaches, turns, then goes to the trucks (straight line plus a quarter for the roads, at 10 mph). A wagon let go heading away from the trucks has to go to that edge and come all the way back, so a closer wagon can go ahead of it. Harvester A's direction comes from its wagon path; B12's from its path pieces (up to 5 minutes behind; until they come in, it uses the middle of the field).
- **Each wagon still on its way says "on the way ~12:07".** The heading says "in the order they reach the trucks".
- **Moving a wagon by hand still wins.** A wagon you drag keeps its spot.
- **Off** (administrators and managers) puts the line back to the order they were let go.
- **Database (already applied, nothing to run):** new `_wag_travel`, `_wait_rekey`, `wag_spot_set`; `_wait_list`, `_wait_save` and `_wait_flow` use the arrival time when a loading spot is set. With no spot set, everything works as before. The old versions are saved in fix_backup 908 to 911.
- Spanish for the new words. Carries 17.1 to 17.4. Not 16.11.

## Build 2026-12-17.4: tons per acre only on acres with data
The app started mid-season, and a field cut today is not weighed until the next morning. Tons per acre now counts a field only once it has data: acres cut (for an open field, what its machine has covered so far) and the mill's weight for nearly all of it (90% of its loads). Fields with no data are left out instead of pulling the number down.
- **Map › Breakdown:** T/ac and Lb/ac by variety, stubble, burned, machine or field use only those fields. A line says how many: "T/ac and Lb/ac count only fields with weighed tons: 48 of 58 fields cut, 622 ac." The cut % still counts every cut acre. Belmont by variety: 299 went from 14.0 to 33.0 t/ac, plant cane from 21.5 to 28.9.
- **The same everywhere tons per acre shows:** the Tons/ac and Sugar/ac map colors, the field list, a field's details ("t/ac once weighed" until it is), the bar under picked fields, Compare, the Variability report (summary and Field by field) and the CSV export.
- Carries 17.1 to 17.3. Not 16.11.

## Build 2026-12-17.3: Live: numbers fit their boxes, varieties under the description
- **Live:** the units (t, t/hr, gal/hr, rpm, mph) are small next to the number, so Fuel no longer runs out of its box on a phone.
- **Varieties:** each machine's "Variety today" (each variety with its tons) is now right under its description line (field · track · variety · stubble), above the boxes, instead of under the boxes.
- Carries 17.1 and 17.2. Not 16.11.

## Build 2026-12-17.2: Variability report: Smooth and Raw side by side; tons per acre
- **View report: Smooth and Raw data side by side.** Each map (Tons/acre, TRS, Lb sugar/acre, Brix, Fiber) is one row: its name and average, Smooth on the left, Raw data on the right, one color key under the pair. About half the scrolling. The PDF is laid out as before.
- **Several fields picked: tons per acre used every field's whole acres.** A field still open counts what is cut so far on the Map, but the report divided by the whole boundary. It now uses the same acres as the Map (also in the Field by field table).
- **Tons/acre and Lb sugar/ac at the top of the report** counted only the logged trucks. The mill's tons with no truck tapped (put on the fields cut that day, as on the Map) are counted now, so the report and the Map agree.
- **The maps' tons per acre.** The machine gives the pattern; the level is now set to the field's weighed tons per acre (its tons over the acres the Map counts), once the mill has weighed nearly all of it. On Belmont, where the TRS, sugar, brix and fiber maps came from the wagons' own paths, the sugar map read about a third of the real number (Model 213 + 214: 3,539 lb against about 9,300). Colors do not change (they are % of the average). The note under the map says how far the machine was off.
- **When the machine and the trucks are far apart** (25% either way), the map keeps the machine's level and says so in red: "The machine reads 39.8 t/ac here, the trucks logged to it 21.3." That usually means loads logged to another field, or a field not all cut (Hester 113 and 114 do this).
- Spanish for the new words. Carries 17.1 (Compare bars). Not 16.11.

## Build 2026-12-17.1: Compare bars: the longer bar is the better one
Map › pick fields › Compare. Only the bars changed: the numbers beside them, the table under them and every database call are the same. Build 2026-12-16.11 is NOT in this one.
- **The best bar was drawn short.** The blue "best" bar shared a style name with the page header, which pushed it 16 pixels to the left. So the highest TRS (243) had a shorter bar than the next one (233), and the same for Brix and the rest. It has its own style name now and the best bar is the full bar.
- **Lower is better where it is:** Fiber % and Fuel (gallons per ton). The lowest one gets the long blue bar and the heading says "lower is better". Before, the highest fiber was the one in blue, and fuel said "shorter is better".
- **Higher is better:** Tons (new bar), Tons per acre, TRS, Lb sugar per acre, Brix, Throughput.
- **The bars show the gap.** TRS 243, 233 and 212 were 100%, 96% and 87% of the bar: the same at a glance. Now the best is the full bar and the others are shorter by how far behind they are (79% and 40% here). Fields within 15% of each other keep bars close together; a field under a third of the best is drawn plain, from zero.
- **Fan rpm** is neither better nor worse: a plain bar, no blue.
- Spanish for the new words.

## Build 2026-12-16.10: tab row stuck mid-screen, Louque's on the Map, weak signal, switching back to wagons
- **iPhone: the tab row in the middle of the screen.** After typing (a record, a burn, Season numbers) the iPhone can leave the page pushed up by the keyboard's height: the tab row sat in the middle of the Map and the header was gone. Once the keyboard closes the page now settles itself, and while the screen still reports the shift the tab row, the header, the field bar and the panels move with it. Could not be reproduced off an iPhone: tested against a stand-in for the stuck screen.
- **Map: Louque's.** Loads logged on "Louque's" (straight apostrophe) did not match the map's "Louque’s" (curly), so 75 Belmont loads (2,116 t, 9 fields) were on no field. They match now.
- **Map on a weak signal.** The Map reads the harvest one day at a time. A day that did not come in was left out without a word, so its fields showed not cut. Each missed day is now asked for again (twice); if one is still missing the Map says so, with Try again.
- **Switching a farm from One tap a truck back to wagons** (Tools › Settings › Trucks and wagons): the switch time is saved (`wagons.since`), and wagons cut before it are no longer listed as "older wagons were never put on a truck". Clearing that list would have taken them out of the machine tons.
- Carries 16.8 and 16.9 (farm numbers on the Map from the Season page and its latest checkpoint), which were not uploaded.
- Database, 16 Dec: Belmont's last 6 wagons (B 506, 507, 508 and K 628, 629, 630) were left waiting and held for 17 Dec; old rows in `fix_backup` 902 to 904. A change to `wag_missing` and `wag_start_fresh` (the same switch rule on the server) is written but NOT applied: it waits on Brandon's word (old definitions saved, `fix_backup` 905 and 906).

## Build 2026-12-16.9: the latest checkpoint counts
- The Map's farm numbers (16.8) take the Season page's **latest checkpoint** (saved set) when its acres harvested are ahead of what is typed in Enter numbers, with that checkpoint's tons and TRS; otherwise the current Season numbers. Updating acres through Checkpoints reaches the Map.
- No database change.

## Build 2026-12-16.8: farm numbers from the Season page
- The app was not used from the start of harvest, so each farm's **acres cut, % cut, t/ac and TRS** on the Map (All farms rows and the Breakdown's farm total) now come from the **Season page**: acres harvested, and the mill's season tons and TRS (Cane Track). Marked "from Season".
- A farm without Season acres shows only what was logged in the app, marked "logged in the app only". A farm with no field map shows its Season acres harvested, t/ac and TRS.
- The rows inside a farm's Breakdown (by variety, stubble, field, machine) are still the fields as logged in the app, and say so.
- No database change (reads the Season numbers already saved).

## Build 2026-12-16.7: zoom buttons bottom right
- The map's + and − zoom buttons are in the bottom right corner of the map (they were top left), on every farm and on All farms.
- No database change.

## Build 2026-12-16.6: More is Tools
- The **More** tab is now **Tools** (Spanish: Herramientas). Inside it: **Farm tools** (tank mix, harvest by field, yield check, day counter), **Setup** (managers: Trucks) and **Settings**, as before.
- No database change.

## Build 2026-12-16.5: Today is Daily
- The **Today** tab is now **Daily** (Spanish: Diario). Its addresses are `#daily`, `#daily-all` and `#daily-mill` (Mill reports); the old `#today` links still open the same pages.
- **Mill report straight from Mail (iPhone Shortcut):** Share the PDF from Mail to a Shortcut that sends it to the mill report address (Setup › Mill reports) and opens `#daily-mill`. Nothing is saved on the phone. Steps are in the chat of 16 Dec 2026.
- No database change.

## Build 2026-12-16.4: Live is the day's report by machine
- **Today** at the top: the day's tons and wagons, acres cut, tons per acre, the last hour, and the varieties cut today with their tons.
- **Each harvester:** what it is doing now, then tons (wagons), acres cut, t/ac and the last hour; throughput, and from the harvesters that send them (the CM5 box, the 570) fuel (gal/hr and gal/ton), fan rpm and speed, averaged while cutting. Then its variety today, the fields it cut and its cutting hours.
- A harvester without machine numbers shows a throughput from its tons over the time between its first and last wagon (marked *).
- **Today's weather** at the farm's fields under the Today numbers: temperature now with the day's high and low, wind (from, mph, gusts), humidity, and rain today with its chance (Open-Meteo, the same service as the Burn panel; every 15 minutes).
- Acres cut come from the machines' field sessions for today. Tons are the recorders' (the mill report is final).
- The quota and today's loads are off Live (they are on the Board).
- Spanish added. No database change.

## Build 2026-12-16.3: gentler zoom, the bar over the tabs, the hour strip first
- **Picking fields:** each tap on a small field zooms in a smaller step (two levels far out, then one), and a tap picks the field once it is about the size of a fingertip (48 px). It no longer zooms in as tight (17 at most).
- **On phones, the bar with Record, Burn, Compare and More covers the bottom tab row** while fields are picked, so the map keeps its room. Clear brings the tabs back.
- **Burn panel:** the hour strip (each hour's wind and clearing) is the first thing under the title, then the smoke summary, Standing cane / Trash mat, date and time, and the buttons.
- No database change.

## Build 2026-12-16.2: a harvest map decides which fields are cut
- **Upload it:** Map › Harvest › Yield map › upload a GeoJSON or zipped shapefile (Deere, Yote or the recorders). Tick **Harvest map: use it for which fields are cut**, and set Harvested to the last day it covers. Several can be ticked (they add up). Owner's operation only, like the other yield tools.
- **Fields it covers count as cut, tons or no tons** (no truck or mill report yet: "Cut by the harvest map (53%), no tons yet"). Its covered acres count until 80% of the field is covered; then the whole field counts. A field a recorder has open or closed keeps the recorder's rule (the larger of the two paths).
- **Fields with loads that it shows not cut** (and whose loads are on or before its Harvested day) show not cut on the Map with a warning to check their loads. Their acres and tons stay off the acres cut, tons per acre and the farm's numbers until the loads are fixed; the Breakdown says how many fields and tons. The loads themselves are not changed.
- How covered is worked out: the field on a 20 m grid; a square counts once a map point falls in it.
- Spanish added. No database change: the tick is saved with the file.

## Build 2026-12-16.1: 15.9 blended into the redesign
- Everything in 15.9 below (Burn on the Map with the smoke cone, one set of numbers), on top of the redesigned Map, Board, Today, Season and More (15.3 to 15.8).
- **Burn panel and the map together:** when Burn opens, the map moves up above the panel right away and fits the picked fields, with the fire spot showing, so the smoke cone draws where you can see it. Before, the map only moved once the weather and the cone came in; with a weak signal the panel covered the map.
- No database change. Upload `index-2026-12-16.1.html` (preview at `/index-2026-12-16.1`) and `README.md`; you can skip `index-2026-12-15.9.html`. When you are happy, rename it `index.html`.

## Build 2026-12-15.9: the Burn log on the Map with a smoke cone; one set of numbers
**Burn on the Map (More › Tools no longer lists Burn log)**
- **Pick the fields on the Map, tap Burn.** A short panel opens under the map and the **smoke cone draws on the map itself**, from the fields picked: where the smoke heads, how far the thick smoke and the ash should reach, mile rings, and how well it clears (good, fair, poor). The panel says the wind (from and mph), fire out and smoke gone times, lift, fog by morning, and the category day with the best time to burn.
- **Hour strip:** each hour of the day with its wind and clearing. Tap an hour to see the cone for that time. Standing cane / Trash mat changes it too (trash mat: 2 hours of fire, no ash).
- **Weather:** the wind is the forecast for that hour at the fields. The nearest weather station is found from the fields the first time, and its reading goes in for the first hour once it arrives. With no station reading, the burn is saved with the forecast's wind.
- **Save burn** saves the fields, time, weather, where the fire was and the smoke estimate (with its picture for the PDF). **All the numbers** opens the full form (weather boxes, category day, notes, weather station).
- **Burns** (top of the Map, managers and administrators): the saved burns, CSV and PDF as before. **Smoke on the map** on a saved burn draws its cone from the weather logged with it. **New burn: type the field** is for a farm with no field map.
- Tapping more fields while the panel is up adds them to the burn. The crew have a **Smoke** button in place of Burn (the cone, nothing to save).
- Old links to the Burn log open the Map with the saved burns. `smoke-trial.html` is no longer used by this build (leave it in place for the live `index.html` until this one replaces it).

**One set of numbers**
- **Map:** every tons per acre on the Map (field rows, the bar under the map, a field's Harvest line, Variability, Compare) is over the acres that count for the field: its path while a machine has it open, the whole field once closed. **Compare's Acres column** shows those acres, with the whole field beside it when they differ.
- **Mill tons with no logged truck** (a truck nobody tapped; the mill report lists it unmatched): on the owner's operation, on farms with recorders, those tons go to the fields cut that day (else the fields a machine had open), like a load with no field. On other farms they stay off the fields. The Breakdown says how many tons either way, and a field's Harvest line says its share. Administrators and managers only: the crew's Map does not read the mill reports.
- **Season › Enter numbers:** under Acres harvested so far, "The Map counts X ac cut so far of Y ac to harvest", counted the same way as the Map, with **Use the Map's acres** (a typed number is replaced only on a second tap; total acres to harvest fills in only when it is empty).
- **Quota in tons:** the Board names the loads not weighed yet, and about what they hold once 3 loads are weighed. When the quota counts as made is unchanged.
- Spanish added for the new labels and for the Burn form.

**Database (already applied on 15 Dec, nothing to run)**
- `_mr_apply`: a load the mill split over several tracts (the same receipt in several tract reports) keeps each report's share in `millParts` and carries their sum, TRS weighted by tons. Before, each tract's report overwrote the load with its own share. Match again now keeps a report's weather. New helper `_mr_parts_sum`. The old function and rows are in `fix_backup`.
- **Armant, Lafourche, Nov 16 and Nov 24:** the 31 reports were matched again. Nov 16 is 747.35 t on 27 loads, Nov 24 is 848.77 t on 30 loads (they showed 24.89 t and 443.08 t). Every other load is unchanged.
- The SQL is in `db-2026-12-15-mill-split-loads.sql` for the record.

Upload `index-2026-12-15.9.html` (preview at `/index-2026-12-15.9`) and `README.md`. When you are happy, rename it `index.html`.

## Build 2026-12-15.8: the machines open and close the fields; map zoom and scroll
- **Acres cut (owner's operation, Edge 101 / CM5 machines):** a field a machine still has open counts the acres its path has covered so far. Once the machine leaves it for another field, or closes it, the whole field boundary counts, and tons per acre is the mill's tons over the whole field. A closed field the machine only touched in passing (under 15% of it) counts its path acres only, unless its tons show it was really cut (a dropped recorder).
- **Loads with no field on them** (a recorder dropped, a wagon not recorded): the mill's tons go to the fields cut that day, shared by what each field got that day. When nothing was recorded that day, they go to the fields a machine had open that day, by acres.
- **Loads typed with a field that is not on the map** stay off the Map's numbers (they used to be shared into that day's fields and raised their tons per acre). The Breakdown says how many are left out.
- **Farms with no yield harvester (Armant, Sweethome and other growers):** nothing changes. A field with loads counts as cut, whole field.
- **A field's Harvest panel** says Open or Closed by the machine, the acres that count and the path acres.
- **Map:** a tap that zooms now zooms in on the spot you touched (it stays under your finger). On phones and iPads a strip on the right of the map scrolls the page: drag it, or tap its arrows.
- Spanish added for the new labels. No database change for this build: upload `index-2026-12-15.8.html` (preview) or, once you are happy, rename it `index.html`. Upload `README.md` too.

## Build 2026-12-15.7: where each machine cut; acres to harvest
- **Which machine** (Map › Harvest) now draws, inside each field, the paths each harvester cut, in its color: the Edge 101 wagon paths, or the recorder's own path where no wagon path was saved (only where it was cutting). The field color underneath is lighter: the machines that cut it. Today, 3 days, 7 days, 30 days or Season (the first time: Season).
- **Acres:** each farm on All farms and the Breakdown show acres to harvest (fields in cane for this harvest), acres left to cut and the percent cut. The Breakdown's first column is To harvest, with left to cut and the percent under each.
- Live is unchanged for now. No database change.

## Build 2026-12-15.6: the whole app in the v2 layout and the new look
Layout only: every button, number and database call is the same.
- **Every page:** the farm switcher is one compact line under the header. The choices under a tab (This farm / All farms / Mill reports, Tools / Setup / Settings) are one segmented bar.
- **Board:** Add truck, Fields and tracks, Add missed load, Edit trucks and mills and Wagon fix sit behind **Tools ▾**; Refresh stays in sight. While editing trucks the tools stay open so Done editing is always there. The quota shows as a big number.
- **Today:** bigger daily numbers (three across on phones). Each breakdown table (by hour, mill, track, variety, field, truck) has a bar under each name, the most in blue. **End of day totals** is a closed panel; tap it to type totals.
- **Season:** the farm, Fetch tons and TRS, and the harvested-to-date numbers first. Then closed panels: **Enter numbers** (liquidation, grower share, each mill, cutting for another farm), **Checkpoints**, **Estimate and projections**, **Saved numbers**. Enter numbers opens by itself when no tons are entered yet. All farms combined keeps its own card, with Settings for every mill in a panel.
- **More › Tools:** the tools are cards with a line on what each does.
- Spanish added for the new labels. No database change.

## Build 2026-12-15.5: Map opens on your farm, one more zoom
- The Map opens on the farm you are on, which is your main farm when the app starts (set it in Settings or the Map's Export / Import panel). "All farms ›" at the top shows every farm.
- Tapping a small field zooms one step further before a tap picks it.
- No database change.

## Build 2026-12-15.4: the Map page in the mockup's look
- **Sheets over the map:** Record, Burn, Compare and More slide up from the bottom over the map instead of opening further down the page or on the Tools page. Close with ✕, by tapping outside, or Escape. The fields stay picked.
- **Burn** opens the full Burn log in the sheet (weather, category day, Standing cane / Trash mat, smoke map, saved burns), with the picked fields, the date and time now and the smoke drawn right there. Tools › Burn log still has it as before.
- **Field list:** each picked field is a row with a tick (tap to take it off), the field and track, a bar for its tons per acre, variety, stubble, acres, cut date and loads, and t/ac and TRS on the right. Tap the row for Harvest, Variability, Burn and Records.
- **All farms:** one row per farm with fields, acres in cane and, once its loads are in, % cut, t/ac and TRS. The field search and Export show once you open a farm.
- **Bars:** the Breakdown has a bar under each name, the best in blue. Compare shows bars side by side (tons per acre, TRS, sugar per acre, brix, fiber; on the owner's operation also throughput, fuel per ton and fan rpm from the CM5 and the 570), the best in blue, then the table and each field's days as before.
- Spanish added for the new labels. No database change: upload `index-2026-12-15.4.html` (preview) or, once you are happy, rename it `index.html`. Upload `README.md` too.

## Build 2026-12-15.3: the new Map page
- **All farms first:** administrators with more than one farm open the Map on all their farms at once. Touch a farm to open it. "All farms ›" at the top goes back. Managers and crew open on their own farm, as before.
- **Tap to zoom, then tap to pick:** each tap on a small field zooms in until it is big enough, then a tap picks it. Pinch and one-finger drag move the map. The little ← → arrows on each side go back and forward through where you have looked.
- **A bar at the bottom** shows the fields picked (acres, t/ac, TRS) with **Record** (the field records with the tank mix), **Burn** (managers and administrators), **Compare** (2 or more fields) and **More** (harvest, variability).
- **Map colors in four rows:** Harvest (cut, t/ac, which machine cut it, wagons, yield), Machine (throughput, fuel per ton, fan rpm, speed), Quality, and Field (variety, stubble, burned, records). Machine numbers come only from the harvesters that send them (the CM5 box and the 570); the rest show nothing.
- **Breakdown** under the map: by machine, variety, stubble, burned, track or field, with Yield, Quality or Machine numbers.
- **Burn from the map:** the date and time are now, the weather fetches by itself (when a weather station is set), the smoke shows once the fields are in, and there is a Standing cane / Trash mat choice that is saved with the burn. The trash-mat burns don't color fields as burned.
- **Wagon fix** is a button on the Board (managers and administrators, owner's operation) and is off the Tools list.
- **Export / Import** sits at the top of the Map (crew: Export).
- Machine colors, Which machine, Machine numbers and Wagon fix stay on the owner's operation only.
- Spanish added for the new labels. No database change: upload `index.html` and `README.md` only.

## Build 2026-12-15.2: recorders on the owner's operation only
- The **Live** tab, **Mill vs machine** on Today and the **Mill vs machine** color on the Map show only on the site owner's operation, like the wagon map colors, Wagon fix and the Edge 101 details already did. Other growers' portals see Board, Map, Today, Season and More (crew: Board, Map, Today, Trucks).
- No database change: upload `index.html` and `README.md` only.

## Build 2026-12-15.1: new tab layout (layout only)
- **Tabs:** Board, Map, Live, Today, Season, More. Map is the old Farm page, Today the old Report, Season the old Cane Track. Same pages, same buttons, same data. Crew see Board, Map, Live, Today and Trucks. Mill field managers still see their Report only.
- **The Board opens first**, all year (before, the Farm page opened after harvest).
- **Live (new):** one card per harvester: what it is doing, the field it is in, tons in the last hour and today, wagons, and minutes since its last Edge 101 wagon. Then the quota and today's loads. It reads only what the Board and the Report's Machines already read; nothing new is stored.
- **Today:** Mill vs machine moved here from the Farm page. "Avg between loads" is now "Truck turnaround".
- **Map:** the color buttons sit in three rows (Harvest, Quality, Compare). Export, the field map upload and the main farm are in one panel at the bottom, closed until tapped.
- **Addresses:** each page has its own (#board, #map, #live, #today, #today-all, #today-mill, #season, #season-years, #tools-burn, #setup …), so Back, bookmarks and shared links work.
- **Phones held upright:** the tabs sit at the bottom of the screen. iPads and phones turned sideways keep them at the top.
- Spanish added for every new label. No database change: upload `index.html` and `README.md` only.

## Set it up (about 15 minutes)

1. **Supabase.** Make a new project (supabase.com).
2. **Sign-in settings.** Authentication > Providers > Email. Turn **Confirm email** off if you
   want people in right after they sign up. Leave it on if you want them to confirm their email first.
3. **Database.** SQL Editor > New query. Paste all of `supabase/schema.sql` and press Run.
4. **Keys.** Project Settings > API. Copy the Project URL and the `anon` / publishable key into `config.js`.
   That key is meant to be public. The tables are locked and every call checks who is signed in.
5. **GitHub.** Make a repo and push these files to it.
6. **Vercel.** Add New > Project > pick the repo. Framework: **Other**. No build command. Deploy.
7. **First sign-up.** Open the site, tap **New here? Create an account**, and give your **portal a name**.
   You become that portal's main administrator. Then open Setup and add the farms, mills (with a color for each), and trucks.

## Separate portals for other growers

One site can serve many growers. Anyone who creates an account and types a **Portal name** starts a brand new, empty portal and becomes its main administrator. Each portal's farms, crew, loads, reports, scale keys and tools are private to it, and the database enforces that. No one can see another portal, including you. Just share the site address with other growers. The main administrator can rename the portal on the Your details page.

An older single-portal copy of this site is moved into the first portal automatically the first time you run the newer `schema.sql`. Nothing changes for the people already using it.

## How people get in

**Roles.** Everyone makes their own account (email + password) on the site.
- **Administrator, main** (the person who started the portal, the account holder): sees every farm, the All farms report and the Tools tab, sees everyone with access and who is assigned to which farm, gets a red number on Setup when someone is waiting to join, adds farms, and names crew managers, other administrators and mill field managers.
- **Administrator, secondary**: sees every farm, the All farms report, the Tools tab, and the crew assigned to each farm.
- **Mill field manager**: view only, tied to one mill. Sees the loads going to that mill from every farm that delivers to it.
- **Crew manager** (one or two per farm, set by the administrator in **Setup > People**): manages their own farm only. Can add, edit and remove trucks, edit mills (with colors), tracks and fields, copy or renew the farm's invite link, and make crew into managers or remove them.
- **Crew**: log loads, add and edit trucks, and edit tracks and fields on their own farm only.

**Inviting crew.** In Setup > People, copy the farm's **Invite link** and text it to the crew member. They open it and create their account. They then wait on an approval page until an administrator approves them in **Setup > People** (the red number on Setup shows who is waiting). **New link** makes a fresh one and the old one stops working. Anyone who signed up without a link sees a "Waiting" page where they can paste a code, or an administrator can place them.

## Scale connection (weights and quotas)

Each farm can have a secret key (Setup > Scale connection, for administrators and that farm's crew manager). Whoever runs the scale app uses it to send:

- **Net weight per load**: truck number + tons (TRS and ticket number are optional). The weight goes onto that truck's oldest load that has no weight yet. If the truck has not been tapped yet, the weight waits and lands on the load the moment it is tapped.
- **Quota**: tons and/or loads, for the whole farm or one mill, for the day.

**One key per mill, for every grower on the site:** the site owner (the first administrator) makes one key for each mill in Setup > Scale connection. The mill's scale app uses it to send weights for all growers in all portals. It can send the mill's own truck ID like `54-154` (hauler number + truck number) and the weight lands on the right grower's load by their hauler number from Setup; with only `154` it goes on the oldest unweighed load for that truck going to that mill. Add `p_farm` if two growers share a number. A quota with a mill key needs `p_farm`. Farm keys made earlier keep working (Older farm keys). Run the new `supabase/schema.sql` before the matching `index.html`.

**Brix and final TRS:** the mill can send `p_brix` with each weight, and later call `scale_final` with the load's ticket number and the final `p_trs` (and/or `p_brix`). The final TRS replaces the first one on that load (the first is kept as the estimate), the load is marked final, and every report and Cane Track use it from then on. Reports show Average brix, "TRS final: x of y", a Brix column in the load log and CSV, and a Brix and final checkbox when you edit a load.

Tap **Copy instructions** on a mill (or an older farm key) to get a ready-to-send text with the web address and example calls. The key is shown only once when it is made. **New key** replaces it (the old one stops working immediately); **Turn off** disconnects the scale. Truck numbers in the truck log must match the scale's truck numbers, and mill names in a quota must match the mill names in Setup.

Tons, average TRS and quota progress show on the Board; the Reports and CSV include tons, TRS and ticket numbers. A manager or administrator can also type or fix a load's tons and TRS by hand (tap the load).

## Reports and metrics

- **Time between loads**: each load shows a Trip time that stops when the truck is loaded again. The Report shows the average time between loads by track, per truck, loads per hour by track and farm, and a per-truck efficiency (100% = the average for trucks hauling to the same mill from the same track, since mills are different distances). Gaps under 10 minutes or over 4 hours are not counted.
- **Harvest to date**: a Report mode that adds up the season from the farm's Begin harvest date (September 1 until changed).
- A truck added on a day keeps its new-truck mark all day and in the reports, even after it is weighed.

## Tools tab (administrators)

Run the latest `supabase/schema.sql` once so the Tools data is shared between administrators. Without it the tools still work but save on that device only.

- **Tank mix**: product list without prices. Prices are added by uploading a CSV (product, price, per, year, optional category), pasting rows, or typing them. Prices are never included when a mix is sent.
- **Cane Track** (first chip; the old Sugar per acre):  per mill (tons x TRS x liquidation), combined per farm and for all farms, with a date, saved sets, a progress table, edit and CSV. Tons and TRS can be fetched from the truck log.
- **Burn log** (on the Map since build 2026-12-15.9, not in Tools): farm, track and field, date and time, and weather. Fetch weather fills in the category day, mixing height and transport wind from the National Weather Service fire weather forecast for the burn's zone, plus the readings from the nearest weather station. Each farm has its own list and its own CSV. Wind shows the compass point (N, NNE, SW…) with the degrees, and either can be edited.

## Notes

- **Active track and field** (both optional) are chosen at the top of the Board and shared by the whole farm. Every load logged is stamped with them. Crew and administrators can both add or remove track and field names (crew from the Trucks tab). Administrators and crew managers manage mills.
- A new calendar date starts a clean board. Trucks stay on the roster.
- The board refreshes every 5 seconds and right after any tap. The time a truck stays In route before returning to Waiting is set per device.
- Farm separation is enforced in the database: a crew account cannot read or write another farm's data.
- The earlier Claude-hosted version keeps its own data. Nothing is copied over, so set up farms and trucks again here.
- To lock a person out, remove them under Setup > People.

- **Share PDF report**: the Report, All farms report, Sugar per acre and Burn log each have a Share PDF report button. It makes a PDF on the phone and opens the share sheet (text, email, print), or downloads it. Sugar per acre shows one farm at a time, or All farms combined with every farm broken down by mill and the total.

- **Burn log, gust and best time**: the weather has a wind gust box (filled in when the station reports a gust). Gusts show on the screen but are left out of the CSV and PDF. Next to the category day it shows the best time to burn (for example, category 2: 11 am until 4 pm) and warns if the burn time is outside it. The All farms report has a Harvest to date choice in Days to show, with each farm's loads, days, trucks and tons and the total.
- **Sugar per acre, checkpoints**: each saved set is an end-of-day checkpoint, newest on top. Pick a month, or choose Since and To dates (any saved date, the numbers on screen, or the start of harvest), to see the results of just that period: new acres, tons hauled, average TRS, tons per acre and lb sugar per acre, worked out as the new total minus the old total. Below is the running average from the start through each checkpoint, with total lb sugar last. Both are in the PDF.
- **Tools for crew managers**: a crew manager now sees the Tools tab with Sugar per acre and Burn log for their own farm only and the shared Tank mix recipes (managers can use and edit them, like administrators). Their burn and sugar data is kept in separate per-farm documents, so a manager cannot see or change another farm's logs. Administrators still see every farm. Run the latest `supabase/schema.sql` first. The first time an administrator saves in either tool, the older combined log is split into per-farm documents automatically.
- **Truck ID at the mill**: in Setup, an administrator can enter a farm's hauler number (for example 54) and tick the mills that know a truck as hauler-truck (for example Lula Westfield and Lafourche). The Board keeps the 3 digit number. For loads going to the ticked mills, the load log shows the mill ID next to it (54-154) and the CSVs have a Mill truck ID column.
- **Edgard tracts**: each farm card in Setup has an Add the Edgard tracts button that adds the 11 Edgard tracts to the farm's tracks (only the ones not already there).

## Backup and restore
Setup > **Backup** (administrators) has **Save to phone**, which downloads everything (loads, trucks, tracks, fields, Cane Track, Seasons, burn log, yield) as one file, and **Restore from phone**, which loads that file back. Save a copy before big changes.

## Trucks and farms
- **Batch edit** (Setup, trucks card): change the mill, hauler or other fields on many trucks at once, or clear a mill's trucks and start again. Old logged loads are not changed.
- **Copy from another farm**: each farm keeps its own tracks, fields and varieties. Copy a list from another farm once, then edit it; the farms stay separate. Reports can still combine them.
- **Mill start date**: pick the date, then tap **Set** (or **Clear**). It only saves when you tap Set.

## Cane Track, step by step
1. **Date of this data set** is the first entry on each farm's card. Set it to the day the numbers are for.
2. Enter **Acres harvested so far**, then tons and TRS per mill (or fetch them from the truck log).
3. **Estimate for the rest**: total acres to harvest, **Remainder est. tons per acre** and **Remainder est. TRS**. The projections blend what is already hauled with this estimate.
3b. **Cutting for another farm** (below the mills): if your crew cuts cane for a different farm, tap **+ Add cane cut for another farm**, pick the farm and enter its acres, tons and TRS. It stays out of your farm's totals and counts in the other farm's. Both cards say so, and the reports show a "cut for" line on your farm and an "of which cut by" line on theirs.
4. **Projections** show the projected total tons and lb sugar per acre for each farm and for all farms combined.
5. **Save as new set** keeps the day's totals as a checkpoint. Pick a week in the weekly picker to see just that week's results.
6. At the bottom, **How we compare to prior years** shows tons hauled by day of harvest against last season, and bar charts of total tons, tons per acre and lb sugar per acre by year, with this year's projection in amber. It only appears when there is earlier data (import it in Seasons). In All farms, each farm's week to week stays separate.
7. **Share PDF report** and **View PDF** make the Cane Track report: farm table, a **Last week** table (each farm's latest week, tons this week, last year's tons at the same point, ahead or behind, and an All farms combined row), results, left to harvest, checkpoints and the comparison charts.

## Seasons: history and week by week
Import past years (columns above) and the weekly sheet (**Import weekly history**: date, farm, acres, total_acres, tons, trs, est_tons_per_acre, projected_trs, projected_tons, projected_lb_sugar_per_acre). **Week by week** shows this season against last year at the same week. Saving a set in Cane Track adds that week by itself. The Seasons PDF opens with the charts.

## Burn log and smoke map
Since build 2026-12-15.9 the Burn log is on the Map: pick fields, tap Burn, and the smoke cone draws on the map. Saved burns are under Burns at the top of the Map. See that build's notes above.

## Yield check and administrators
Yield check data is shared, so administrators see every farm's samples and all Tools data. Managers see their own farm's.

## Day counter (Tools)
**Day counter** gives the days between two dates (also in weeks and days, and counting both dates), and adds or subtracts a number of days from a date (use a minus sign to go back).

## Cane varieties

Each farm has a list of cane varieties (Setup farm card, or **+ Add or edit…** in the Board's Cane variety picker, which crew can also use). The picked variety is shared like the active track and field and is stamped on every load; fix it per load with Edit. The Report adds a **by cane variety** table (loads, tons, average TRS) and the CSV has a Variety column. Run the new `supabase/schema.sql` so crew can edit the list.

## Left to harvest and ship (Cane Track)

Each farm card has **Total acres to harvest** and **Estimated tons per acre**. Cane Track shows acres harvested (%), **acres remaining**, **estimated tons left to ship** (remaining acres x estimate) and the projected total tons. Leave the estimate blank to use the tons per acre so far. All farms combined adds a table by farm and the total, and the PDF includes it.

## Seasons (year after year)

Tools > **Seasons** keeps each year's result per farm (acres, tons, TRS, lb sugar) inside that farm's Cane Track document, so crew managers see their own farm and administrators see all. **Save this season from Cane Track** copies the numbers now in Cane Track for a year you type (saving the same year again replaces it). Past years can be typed in by hand, edited and deleted, or imported: pick a CSV file or paste rows with the columns `year, farm, acres, tons, trs, liquidation, lb_sugar, notes` (a template can be downloaded; the farm name must match a farm on the site; a row for a farm and year already saved replaces it). The analytics show years saved, average lb sugar/acre, tons/acre and TRS, the last 5 year average, the best year, bar charts by year with the current season in amber, a by-year table with the change from the year before, a compare-two-years table, and for All farms a farm-by-year table. A PDF can be shared or viewed. No SQL change is needed.

## End-of-day totals

Admins and managers can type a day's total tons and TRS per track and/or field (Reports tab, "End of day totals"), for any day including yesterday, for days without mill weights. Typed totals stand in for the logged loads they cover, show in Reports under "breakdown by track and field", and Cane Track's fetch includes them (checkbox "Include end-of-day totals", on by default). Stored in the farm's `tools/sugarlog-<farm>` doc as `dayTotals`; no SQL change.


## Smoke map (admin only, trial)
Admins see a "Smoke map (trial)" chip in Tools, a "Smoke map" button on each saved burn, and "See smoke map" on the burn form. It opens `smoke-trial.html` with the burn's location, start time and the weather fetched in the Burn log. The page shows a projection only, with a disclaimer. Each time the map is viewed from a burn, the estimate (thick smoke miles, fire out time, lift, ash distance, fog) is saved in that burn entry as `smoke`. It is never shown in the Burn log list, CSV or PDF. No SQL change. Upload `index.html` and `smoke-trial.html` together.

### Saved smoke picture and report choice
Opening the Smoke map from a burn also saves a small picture of the projection and its description in that burn entry (`smoke.pic`, `smoke.desc`). Admins can open it later with "Saved smoke". The Saved burns card has a checkbox, "Include smoke projections in the PDF and CSV", off by default. When it is on, the PDF adds the picture and description for each burn that has them, and the CSV adds a `smoke_projection` column.

## Yield check (Tools)
Mark A, drive to B, and Mark B take the phone location and add up the distance. Pause skips the headland turn. Distance times row width times rows cut gives the area cut. Weight (tons or pounds) divided by that area gives tons per acre. Each pass saves with farm, field, variety, stubble year, harvest year and date, and stays on that phone. Download the CSV to keep a copy.

## Mill start dates
Each mill has its own start date in Setup, per farm. Cane Track fetch and the roll-up reports leave out a mill's loads from days before its start date. The Board shows "(starts Oct 17)" next to the mill until then. Managers need the latest `schema.sql` to set it (admins do not).

## Renaming mills, tracks, fields and varieties
A rename carries everything with it: trucks set to the mill, all logged loads since harvest start, typed day totals, burn log entries (track and field), and a mill's color, start date and hauler codes. If something is still stuck on an old mill name, Setup has "Trucks tied to a mill name that is gone" and "Check logged loads for old mill names", each with a Move button.

## Harvesters (open field per harvester)
Add your harvesters on the Board under **Fields and tracks** (crew can too). Each one gets a row in a **Harvesters** card on the Board:
- **Open field / Next field**: pick the track, field, variety and stubble the harvester is starting. Next field also closes the field it was in, with its **monitor tons**, **field acres** and burned or green (all optional, and fixable later). The Board's track, field and variety pickers follow the field just opened.
- **Weigh wagon**: the weigh wagon's scale weight and the monitor's estimate for the same wagon. These correct that field's monitor tons.
- **Close field**: when a harvester stops without starting another field.

**Wagon boxes:** while a harvester has a field open, every waiting truck shows 3 wagon boxes under its number in a triangle (two bottoms, and the split wagon on top of both), and each harvester has its own color (blue, orange, and so on) and a letter. Tap the colored letter next to a harvester's name on the Board to change it (one or two letters, like A or JD). Pick the harvester under **Wagons coming from**, then tap a box as each wagon dumps. The 3rd wagon logs the truck as loaded. Tap a filled box to switch it to the next harvester or clear it. The boxes are shared, so every phone on the farm sees them fill. After loading, the truck shows a small color bar of its 3 wagons while it is In route.

Every truck is logged as **3 wagons**. Tapping the truck number still logs it right away, and any empty wagon is filled from the picked harvester. With one harvester open, all 3 come from its field. With two or more open, pick **Wagons filling trucks from** on the Board; when a truck gets wagons from more than one harvester, tap the load and set each wagon (a wagon left Empty splits the truck in halves). Mixed loads show "Mixed: F12 ×2, F7 ×1" in Today's loads and are marked `mixed` so TRS by variety can leave them out later.

**Tools > Harvest by field** shows each field per season: monitor tons, weigh-wagon checks, the correction (the field's own checks, or the farm's season average when it has none), calibrated tons, acres, tons per acre and average wagon weight, with tables by variety, by stubble and by variety and stubble, and a CSV. Seasons run fall to fall (January cutting counts in the season before).

Run the new `schema.sql` before uploading the matching `index.html`. Each harvester's open field is stored at `farms/<farm>/active/h_<name>` and each field it cuts at `farms/<farm>/harvest/<id>`, so the Edge 101 can open fields later the same way.

## For now: field and track per harvester (wagons off)
Wagon boxes, waiting wagons and the weigh wagon button are turned off for now (`HV_WAGONS = false` in `index.html`; `edge_report` ignores the wagon boxes too). Each harvester just has its open field and track: by hand with **Open field / Next field / Close field**, or by itself from its Edge 101. With two harvesters open, pick the one the truck is loading from under **Trucks loading from**, then tap the truck number: the load gets that harvester's field, track, variety and stubble (shown with its letter in Today's loads). With one open, every truck goes to its field. The Edge 101's wagon messages still send each field's tons to Harvest by field. The sections below describe the wagon features for when they are turned back on.

## Edge 101 field recorder (automatic harvester)
A harvester with an Edge 101 (firmware v0.4.0.36 or later) can run itself on the Board. A harvester without one keeps working by hand, side by side.
1. **Make its key:** Tools > Harvest by field > Edge 101 connection > **Make key** next to the harvester (administrators and the farm's manager). Copy the three lines shown: truck log address, public key, harvester key. The harvester key is shown only once; **New key** replaces it and **Turn off** disconnects it.
2. **On the Edge 101:** join the iPad's Personal Hotspot on the Network tab (turn on Maximize Compatibility on the iPad), then on the **Truck log** tab paste the three lines and turn it On.
3. **What happens:** when the recorder starts a record, the harvester's field opens on the Board with its variety and stubble (new field, track and variety names are added to the farm's lists). Each wagon the recorder clears goes into the next box of the truck that harvester is filling, in its color and letter, and the 3rd wagon logs the truck (when the truck or the farm has only one mill; otherwise the boxes stay full and the truck shows "Pick the mill, tap ..."). An Edge wagon never goes into a truck the other harvester is filling: when its harvester has no truck started, the wagon waits ("1 wagon waiting") and the logger taps an empty box on the truck it went into. The recorder's field tons go into Harvest by field as totals (a field reopened is not counted twice).
4. Every box tap is now saved one box at a time in the database (`wag_set`), so a tap and a wagon from the recorder at the same moment never overwrite each other.

Run the new `schema.sql` before uploading the matching `index.html` (new: `harv_keys`, `edge_seen`, `harv_key_new/list/off`, `wag_set`, `edge_report`).

## Housekeeping
`index2.html` is an old unused page and can be deleted. `config.js` holds your own Supabase address and key, so never replace it with a file from anyone else.

## Mill reports (the mill's Daily Cane Receipt)
The mill emails a **Daily Cane Receipt** PDF once a day, in the morning, for the day before. Administrators see mill reports for every farm; a crew manager sees and uploads them for their own farm. The truck log reads it and puts each weigh-in on the load it came from, with the mill's net tons, receipt number, scale time and, for the loads the mill cored, brix, pol, purity, fiber, TRS (marked final) and CRS. The load keeps its track, field, variety, stubble, harvester and Edge 101 split, so every ton and pound of sugar traces back to the field it was cut from.

**Report layouts it reads:** the Daily Cane Receipt with ACCOUNT NUMBER (Lafourche style), the Daily Cane Receipt with TRACT and TRX# columns (hauler-truck numbers like 9095-416), and Raceland Raw Sugar's Daily Transaction Report (DTRPublic.pdf; trucks like [395127] are read as 395-127). Raceland's report has no scale times, so a truck's tickets, in the mill's order, go on that truck's loads of that day in the order they were logged, and only when the counts agree; if a truck has a load missing from the log, its tickets are left to place until the log is fixed and Match again is tapped.

**How a weigh-in finds its load:** same day (or late the evening before), same mill, same truck number (54-398 → 398). It goes on that truck's **latest load logged 10 minutes to 4 hours before the weigh-in**, because a truck is weighed before it can be loaded again. If that load already has an earlier weigh-in, a log entry is missing, and the weigh-in is left "to place" instead of being put on the wrong load. The farm and mill are worked out from the loads that fit (no setup needed). Sending the same report twice changes nothing.

**Setup > Mill reports** (administrators for every farm, crew managers for their own farm):
- **Upload mill report (PDF):** pick one or more receipts from the phone.
- Each report shows tons, TRS and how many loads matched. **Details** lists weigh-ins with no logged load, loads logged with no mill weight, and **Where the cane was cut**: loads, tons, TRS and lb sugar (TRS) by field, variety and stubble (a split truck is shared by its fields; TRS from the loads the mill cored, and the day's TRS for a field with none cored). After logging a missing load or fixing a time, tap **Match again**.
- A report that fits no logged trucks yet (administrators see these) (trucks not logged, wrong day) is kept at the top: **Try again** or **Delete**.
- **Email in** (administrators): **Make address** gives a web address with the portal's key, shown once. Anything posted there lands in your portal.

**Weather for each harvest day:** when Mill reports opens, the page looks up each report's day on Open-Meteo (free, no key) and saves it on the report: high and low °F, rain that day, over 3 days and over the week, humidity, top wind, and the coldest night in the week before (32° or below shows as a freeze). It uses the farm's weather spot (administrators: **Change weather spot**, type latitude, longitude or tap **Use where I am**), or the River Parishes (30.03, -90.77) until one is set. **Compare harvest days and weather** puts each day's tons and TRS beside its weather. A day the weather service has not filled in yet is tried again the next time the card opens.

**Missed wagon buttons at the top (build 2026-12-08.11):** in .10 the **+ B missed** buttons sat under the list of every Edge wagon from the last 14 hours, out of sight. Now they are the first thing on the sheet when an empty box is tapped (a yellow card), and on a ✋ wagon's sheet the "Recorder missed this wagon: never fill it" card is right under the wagon.

**Recorder missed this wagon (build 2026-12-08.10):** on 8 Dec Edgard's Board ran one B wagon behind the trucks. Each hand wagon put in to catch up was filled by B's next recorder wagon a few minutes later (208: #113, #114; 273: #116), so the next truck came up short again. Now, on an empty box, the pick sheet has **+ B missed** (one per harvester) under "Recorder missed this wagon (Board one behind)", and a hand wagon already in a box has **Recorder missed this wagon: never fill it** (and Let the recorder fill it to undo). A missed wagon shows as "B missed ✋" with its estimate, takes no number, and is never filled: not by a recorder wagon coming in, not by the fill buttons in Wagon fix, not by Re-sync wagons. The recorder's next wagon goes on the next box, so the Board lines up with the trucks again. Database: `_wag_backfill` and `wag_hand_list` skip a box with `miss` (old definitions in fix_backup 678, 679).

**Both machines / Separate stays while a machine is down (build 2026-12-07.9):** the choice no longer disappears when one machine is down. Under it the Board says which machine is down and that trucks load for the machines running, with a Back running button for it; the machine's own row on the Board has Back running too. A down machine also comes back by itself as soon as its Edge 101 sends a wagon. While it is down, trucks still load for the machines running, whichever choice is lit; the choice takes effect again when it is back.

**A truck stuck on a machine that is down (build 2026-12-07.8):** a truck loading for a machine that is now down for repair says so on its card, with a button Load it for (the machines running). One tap and it loads for them, its wagons in order (before, it took Not this truck, then tapping the truck again).

**A machine down for repair takes no truck (build 2026-12-07.7):** Edgard A was marked down at 10:34 and the Board was left on Separate; at 12:32 truck 393 was tapped and went to "A only" (the one machine without a truck), so B's wagons waited with nowhere to go. Now a machine marked Down for repair is left out when a truck is picked, put in line or loaded: with one machine running, Separate works as Both machines, and the machine chips only offer the running ones. When the down machine sends a wagon again it counts again by itself.

**Load-to uses the recorders' own tons (build 2026-12-07.6):** 2026-12-07.4 turned each wagon into mill tons with each machine's recorder-to-mill ratio from the last 10 days. That ratio went stale after the 570's cal change and was skewed by K's broken-off pieces, so Belmont truck 357 showed "35.6 t in so far · over by 5.7 t" with 27.6 t on the recorders. Now the Board compares the recorders' tons (the blue total) with the load-to: in so far, to go, and what the last wagon (or each wagon left) should weigh. The numbers are as good as each machine's cal.

**A tare on each truck (build 2026-12-07.5):** the truck form (Edit trucks and mills > tap the truck) has Tare (tons): the empty truck's weight. Typed, it is used for that truck's load-to (50 t minus it); blank, the truck's tare on its mill tickets is used (the form shows that tare, how many tickets and the newest one). A Load to typed on the truck still comes first.

**Load each truck to 50 t gross from its own tare (build 2026-12-07.4):** trucks haul to 50 t gross (100,000 lb), and the mill reports never show more than 50.00 t gross, so cane loaded past that is not counted (20 Nov - 6 Dec: 30% of Edgard's trucks, 40% of Belmont's at Lafourche and 26% at Lula came in at 50.00). Each truck now loads to 50 t minus its own tare, from its mill tickets of the last 21 days (the median; new database function truck_load_info). A Load to typed on the truck still wins; leave it blank to use the tare (the truck form shows the tare, how many tickets and how many hit the cap). The truck being loaded shows the target and what each wagon should weigh: with no wagons in, "Wagons: 3 × 9.8 t on A · 9.5 t on B"; after that, the tons in so far (in mill tons), what is still to go and what the last wagon (or the next ones) should weigh, or over by in red. (Build 2026-12-07.6 dropped the per-machine conversion: see above.)

**Drag wagons on the Board, trucks in line, load-to weight (build 2026-12-07.3):**
- *Drag a wagon:* press and hold a wagon in a truck's box (or in Wagons waiting), then drag it. Drop it on another wagon to swap places (same truck or another truck), on an empty box to move it there, or on the Wagons waiting card to send it back to the line. A waiting wagon dropped on a truck goes in its next open box; dropped on another waiting wagon, it goes ahead of it. A quick tap still opens the wagon as before. The page does not scroll while a wagon is held, and scrolls when it is dragged near the top or bottom.
- *Trucks in line:* while a truck is loading, tapping a truck that pulls up puts it in line (Next in line, numbered) instead of switching trucks. When the truck loading is sent (tapped or sent by itself), the first truck in line starts loading by itself, for the same machine(s), and pulls in the waiting wagons. In line, ↑ moves a truck up, Load now switches to it right away, and × takes it out. One line per farm per day, on every phone. With nothing loading, tapping a truck loads it, as before.
- *Load to:* each truck can have the weight it should be loaded to (Edit trucks and mills > tap the truck > Load to (tons)). The truck being loaded shows "Load to 28.5 t · 19.5 t in so far · 9.0 t to go" (or over by, in red), by the recorder's wagon weights; the trucks in line show it too.

**Cane Track, Last week tons and TRS from the mill (build 2026-12-07.2):** the week's tons and TRS now come from the mill reports themselves: each mill's season total on its report at the end of the week, minus the same at the end of the week before, added up over the farm's mills. Acres still come from the checkpoints. A farm with a mill that has no report from before the week (Sweethome on 6 Dec) still uses its checkpoints. Before, the week was one checkpoint minus another, and a weekly checkpoint row could hold a later day's season total: saving a checkpoint wrote whatever was on screen, so Edgard's 29 Nov row held 30 Nov's total and the week came out 1,018 t short (5,835 t instead of 6,853 t). Saving a checkpoint now writes that checkpoint's own tons and TRS, and on load every weekly row is set back to its day's saved checkpoint. The rows already wrong were fixed in the database on 7 Dec (25 Oct for all four farms held 1 Nov's totals; Edgard 18 Oct and 29 Nov); the old rows are in fix_backup.

**Cane Track, Last week (build 2026-12-07.1):** the PDF's Last week table shows what each farm did that week: acres cut, tons hauled, tons/acre and TRS of just that week (the newest checkpoint minus the last one at least 6 days before it), with the dates, then the season acres and tons, projected total and ahead/behind last year. All farms combined adds the week's acres and tons. Before, Acres cut and Tons hauled were the season totals, so the table did not show the week's work.

**Put the wagons back in order from one box (build 2026-12-06.6):** next to Put it here (type a wagon number into a truck's box) there is **Put it here + the next ones in order**. The typed wagon goes in that box; then a preview shows every truck after it, where each box keeps its harvester and takes that harvester's next wagon in order, truck by truck, for both harvesters (the typed harvester goes on from the typed number; the other harvester is put back in its own order). Wagons left over go back to waiting. Nothing more changes until Apply, and it can be undone like a re-sync. Example: truck 382 took B #20 but #19 had gone in: type B 19 on 382's box, and B #20, #21, ... follow on the next trucks.

**A truck that sends itself (build 2026-12-06.6):** it is logged under the person who picked the truck to load, not whoever's phone happened to be open, and the report's Logged by shows "(sent by itself)". The wait before it sends starts only when the last wagon goes in and the truck is full, however that wagon went in (Edge 101, tapped, typed, moved or re-synced). A wagon swapped or moved after that does not start it again; taking one out stops it until the truck is full again. Before, a wagon typed or moved into a box kept the box's old time, so a truck could leave right after its last wagon.

**No blank track on a wagon (database, 6 Dec):** a field added to an open record whose "open" never reached the Truck Log left its wagons with no track or variety (Belmont 570, record F000005: 107 wagons), so trucks looked mixed. Now such a wagon takes the track, variety and stubble of the newest session of that field on the farm (else the farm's field map), and the session is made. The 570's F000005 wagons were filled in on 4, 5 and 6 Dec.

**Switching farms shows only that farm (build 2026-12-06.5):** after switching farms, the Board could for up to a minute still show the farm just left: wagon times, the new-wagon strip, left-from-yesterday and missing-wagon lists, the scale's waiting tickets and the Machines card. Wagon numbers like "B #129" are on both Edgard and Belmont, so the times and order could even look right. Now all of that is cleared the moment the farm changes and read again for the new farm, and an answer that comes back for the farm just left is dropped. The same goes for the Farm tab and Cane Track: the Farm map clears the other farm's fields (and uploaded yield maps picked there) until this farm's map is in, and Cane Track and Seasons follow the farm picked at the top (All farms stays All farms) instead of staying on the farm picked inside them.

**A crumb is not a mix (build 2026-12-06.4):** when a truck's wagons carry less than 0.1 t from a second field (a turn, or "before first field" when a harvester starts a record), that bit goes to the field with the most tons, so the truck is not marked mixed. On Edgard, 6 Dec, trucks 393, 413, 273 and 398 were all field 110 but showed as mixed over 0.01 t. Real mixes (0.1 t or more) still split as before.

**Type a wagon number into a truck box (build 2026-12-06.3):** crew leaders and administrators can now tap a truck's wagon box on the Board and type the number of the wagon that really went there: tap the harvester (K, B…), type the number from that harvester's Run screen (24), press **Put it here**. The wagon goes in that box, and whatever was in it goes back to waiting. It works on the truck loading now and on the last truck sent. The list to tap is still there below it.

**Variability report (build 2026-12-06.2):**
- **Cut day map:** a new map, colored by the day each part of the field was cut (newest day blue, then orange, green, as on the graphs), with how much of the path each day has. It is on the field's map buttons and in the report (Map: Cut day).
- **Smooth and raw data:** every map picked for the report now comes both ways, smooth (like a yield map) and as the raw path, side by side. Turn either off with Maps: Smooth / Maps: Raw data. On the field page the map button that was called Detail is now Raw data. Four maps to a PDF page, so they stay big.
- **View report:** a new button on the field's Variability page (and on several fields picked together) shows the whole report on a page here, maps one across, with Back, Share PDF and Print PDF at the top.
- **When it is final:** the report shows what is in at the moment it is made. A day's mill numbers come with the next morning's mill report, so make it again after the last day's report is in.

**Farm page map (build 2026-12-06.1):** the "Color the fields by" buttons (Cut, Tons/ac, TRS, Sugar/ac, Brix, Fiber, Mill vs machine, Wagons, Wagon t/ac, Yield map) are now at the top of the map card, above the zoom buttons, so they are in reach without scrolling past the map. The map no longer draws over the page heading and the tab buttons when the page is scrolled (every map on the site stays under the heading now).

**Yield map TRS, sugar, brix and fiber (build 2026-12-05.3):** these maps were always empty. Each stretch of the Edge 101 path is matched to the truck its wagon went on by the wagon's time, and the wagons in a truck never carried the time the map looked for. Now it uses the recorder's own time for the wagon (or, failing that, when it went in its box). The numbers show once the mill report for that day is in (TRS only for cored trucks), so today's cutting fills in tomorrow morning.

**Rain from radar (build 2026-12-05.2):** rain (the day, 3 days, the week) now comes from NOAA's radar rainfall (MRMS: radar corrected with rain gauges, on a grid a few miles across) through the Iowa Environmental Mesonet (free, no key), at the same point as the temperatures; the weather model was missing showers over the fields. A day the radar has no number for keeps the model's. Nothing to type in. Each report's weather is looked up again until the day is 2 days old (the numbers settle by then), and reports saved before this build are looked up once more, so this week's reports correct themselves the next time Mill reports opens. Details shows "rain (radar)" when the radar number is used.

**Getting the emails in automatically**, either way:
1. **Gmail (free):** paste `gmail-mill-reports.gs` into script.google.com, fill in the address and the mill's email, and run `setup` once. It then checks Gmail once a day, between 8 and 9 in the morning, after the mill's report comes in (steps are at the top of the file). A report that comes in late is picked up the next morning, or upload it by hand.
2. **An inbound email service** such as Postmark: point its inbound webhook at the address, then forward the mill's emails to the address the service gives you. It accepts Postmark's JSON (attachments in base64) or the PDF itself as the body.

Files: `api/mill-report.py` (reads the PDF on Vercel; needs `requirements.txt` in the top folder) and the new functions at the end of `schema.sql` (`mill_report`, `mill_report_upload`, `mill_report_list`, `mill_report_again`, `mill_report_key_new`…). Run the new `schema.sql` first, then upload `index.html`, `api/mill-report.py`, `requirements.txt` and `README.md`.


## Version 2026.11.24: what's new
- **Farm tab** (opens first after harvest): every field of the farm with its ID, track, variety, stubble and acres, nearest to you first (the phone's location), with search and track filters. Each field shows when it was cut, its loads and tons per acre, and three buttons:
  - **Harvest**: this harvest's tons, tons/acre and TRS, and the harvester sessions in the field (monitor tons, acres cut). Managers: Open Harvest by field.
  - **Burn**: the field's burns from the Burn log. Managers: Log a burn for this field (track, field and acres filled in).
  - **Records**: every load from the field with the mill's tons, TRS, brix and fiber, lb sugar per acre, and the weather on the days it was cut. A split truck counts by its share.
- **The map** (top of the Farm tab): the farm's field outlines on satellite imagery (Esri), with your location. Color the fields by **Cut** (cut this harvest, not cut yet, not in cane), **Tons/ac**, **TRS**, **Sugar/ac**, **Brix** or **Fiber** (five color steps from low to high, with the ranges under the map; white means no mill numbers yet). Tap a field to open its Records below.
- **Field maps**: Farm tab > Field map. Upload the Yote Farmview shapefile (zipped .shp, .dbf, .shx, .prj) or .geojson once per farm; `api/field-map.py` reads it. Fields split into parts (70-A, 70-B-A…) show as one field. Yote's short variety codes (299) show as the farm's own variety names (L 01-299). Tick "stubble is next season's" for a map Yote has already rolled ahead; the Farm tab then shows this harvest's stubble.
- **Main farm**: an administrator with several farms picks the one the app opens on (Farm tab).
- **Which page opens first**: the Board during harvest, the Farm tab after. Harvest runs from Begin harvest to **End harvest** (new, beside Begin harvest in the Report's season view), or with no end date until 14 days pass with no truck logged.
- **Mill tab**: mill reports moved out of Setup, newest first, with settings at the bottom. The mill's own **PDF** is saved with each report (the same file sent twice is kept once).
- **Backups**: running `schema.sql` first copies every table (farms, loads, trucks, tools, people, portals and the sign-in emails, never passwords) into `backup_runs` / `backup_rows`; the last 5 are kept. Setup > Backup > **Download backup** saves your portal as a file.
- **Field records** (Farm tab > a field > Records > **Add record**): Spray, Fertilizer, Planting, Scouting or Note, with date and time, products and rates (or pick a Tank mix), who applied it, notes, and the same job on other fields of the track in one go. The weather at that field for that hour (temperature, wind and gusts, humidity, rain over 24 hours) fills in by itself from Open-Meteo and is saved with the record. Everyone on the farm (crew too) can add records; administrators, managers and whoever added a record can delete it. Saved in the `field_records` table.
- **Weather on its own**: each field's Harvest, Burn and Records shows the weather at that field right now; Harvest and Records also show the weather on the days the field was cut.
- **Harvest sheet auto-fill**: picking the track and field when a harvester opens a field fills in the variety and this harvest's stubble from the field map (Yote's short variety codes become the farm's names; a map marked next season's is moved back a year), and the field list offers the map's fields for that track.
- **Cutting more than one field**: with a field open, **Add this field: cutting both** keeps the first field open and adds the second (its own harvest session). Each of that harvester's loads is then shared equally between its fields (split, marked blended) until a single field is opened again; the mill's tons and TRS follow those shares.
- **Blended for the day**: loads with no harvester behind them (none picked, no Edge 101, no split) are pooled by day. If they come from two or more fields that day (a field typed "43,47,56" or "32.39" counts as those fields), the fields form one blended group: the day's certified tons and TRS are shared by each field's acres from its field map. The Mill tab's report Details shows a **Blended for the day** table, and on the Farm tab each field in a group says "blended" and shows the group's table in Harvest and Records.
- **Select several fields** (Farm tab, under the search box): tap fields in the list or on the map, then **Harvest** (the fields' loads, tons, tons/ac, TRS, sugar/ac, brix and fiber together, and field by field), **Burn** (their burns, **Log one burn for these fields** with the fields and total acres filled in, and a smoke map with all of them in orange) or **Records** (their records, and **Add one record to these fields**).
- **Fields on the smoke map**: the smoke map draws the farm's field outlines from its field map, with the field being burned in orange, so you can see which fields the smoke and ash cross.
- **Smoke map in Burn, for everyone**: Tools > Burn log > **See smoke map** (or Smoke map on a logged burn), and in each field's Burn on the Farm tab, with the disclaimer that it is a projection only. The separate Smoke map chip in Tools is gone.
- **Unknown mill report layouts**: a PDF the reader cannot read is kept for the site owner (Mill tab > Settings > Report layouts to add, site owner only), and the person who sent it is told so. Send that PDF to Claude to add the layout.
- **Export** (bottom of the Farm tab, everyone): one row per field (parts like 70-A, 70-B joined into field 70) with Field_ID, Farm (track), Variety, Stubble (the map's own label, so Yote keeps its season), Stub_now (this harvest's), Acres, Loads, Tons, Tons_ac, TRS, Lbs_ac (TRS × tons per acre), Brix, Fiber, Cut_first, Cut_last, Apps (sprays and fertilizer recorded), Last_rec and Harvest (year).
  - **Shapefile (zip)**: fields.shp/.shx/.dbf/.prj (WGS 84) with those columns, for Yote Farmview, AccuField, FieldView, John Deere Operations Center and most farm programs.
  - **GeoJSON**: the same, one file.
  - **Harvest by field (CSV)** and **Field records (CSV)** (one row per field and product, with who applied it and the weather) for Excel or any program that imports a table.
- **Certified mill numbers**: the mill report is what the farm goes by. Each matched load is marked certified with the mill's net tons and TRS: a cored load keeps its own TRS (trsFrom: core), a load the mill did not core gets the tract's TRS and CRS (trsFrom: tract), the way the mill pays it. Once certified, the database keeps the mill's tons, TRS, brix and receipt on that load whatever edit is sent; track, field and the rest can still be changed. The load's edit screen shows the certified numbers instead of boxes.
- **What's new** shows once after each update.
