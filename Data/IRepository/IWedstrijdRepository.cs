namespace ITC2Wedstrijd.Data
{
    public interface IWedstrijdRepository
    {
        IEnumerable<Wedstrijd> WedstrijdenOphalen();
    }
}