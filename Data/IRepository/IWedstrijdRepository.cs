namespace ITC2Wedstrijd.Data
{
    public interface IWedstrijdRepository
    {
        IEnumerable<Wedstrijd> WedstrijdenOphalen();

        bool ToevoegenWedstrijd(Wedstrijd wedstrijd);

        bool WijzigenWedstrijd(Wedstrijd wedstrijd);

        bool VerwijderenWedstrijd(int id);
    }
}