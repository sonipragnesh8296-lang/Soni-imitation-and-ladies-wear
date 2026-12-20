# સોની રિટેલ એપ – GitHub પ્રોજેક્ટ

આ ZIPમાં Android WebView એપનો પ્રારંભિક પ્રોજેક્ટ, ગુજરાતી UI, APK build workflow અને Supabase માટે database schema છે.

## APK કેવી રીતે બનાવવી (મોબાઇલ અથવા Laptopથી)

1. ZIP Extract કરો.
2. GitHubમાં નવું repository બનાવો.
3. Extract કરેલી બધી ફાઇલો અને ફોલ્ડરો upload કરો. `.github/workflows/build-apk.yml` પણ upload થવો જરૂરી છે.
4. `Commit changes` કરો.
5. GitHub repositoryમાં `Actions` ખોલો.
6. `Build Soni Retail APK` workflow પસંદ કરો. `Run workflow` દબાવો (અથવા push પછી ચાલે).
7. Build સફળ થાય પછી run ખોલો અને `Soni-Retail-debug-apk` artifact download કરો.
8. Artifact ZIP extract કરો. `app-debug.apk` ફોનમાં install કરો.

## મહત્વપૂર્ણ મર્યાદા – આ પ્રથમ Starter Build છે

- આ buildમાં ગુજરાતી UI, basic sales/purchase/stock/party/ledger entry અને local phone backup છે.
- હાલનું data ફક્ત એ જ ફોનમાં local save થાય છે.
- Supabase schema સામેલ છે, પરંતુ login, cloud sync, automatic offline queue, conflict-safe stock sync, PDF invoice, Excel export અને Google Drive backup હજી આ starter buildમાં જોડાયેલા નથી.
- એટલે આને હાલ production accounting app તરીકે વાપરશો નહીં અને વાસ્તવિક દુકાનના હિસાબ માટે એકમાત્ર રેકોર્ડ ન બનાવશો.
- Multi-phone shared data ચાલુ કરવા Supabase project, login, business membership અને sync implementation જરૂરી છે.
- બધા ફોનમાં local-only build install કરવાથી data આપમેળે એકબીજાને share નહીં થાય.

## દુકાનની વિગતો
- દુકાન: Soni Imitation and Ladies Wear
- Invoice Header: Soni Ghanshyambhai G.
- ફોન: 9104099450
- સરનામું: Near Sagar Kachori, Dalmil Road, Surendranagar

## Build
- Application ID: `com.soni.retail`
- Debug APK: `app/build/outputs/apk/debug/app-debug.apk`
