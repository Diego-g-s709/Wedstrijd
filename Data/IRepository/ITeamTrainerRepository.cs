namespace ITC2Wedstrijd.Data
{
    public interface ITeamTrainerRepository
    {
        IEnumerable<Trainer> BeschikbareTrainerOphalen(Ploeg ploeg);
        IEnumerable<Trainer> TrainerInPloegOphalen(Ploeg ploeg);
        bool TrainerInPloegPlaatsen(Trainer trainer, Ploeg ploeg);
        bool TrainerUitPloegHalen(Trainer trainer, Ploeg ploeg);
    }
} 