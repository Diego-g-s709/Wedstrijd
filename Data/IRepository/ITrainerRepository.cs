namespace ITC2Wedstrijd.Data
{
    public interface ITrainerRepository
    {
        IEnumerable<Trainer> TrainerOphalen();
        bool ToevoegenTrainer(Trainer trainer);
        bool WijzigenTrainer(Trainer trainer);
        bool VerwijderenTrainer(int id);
    }
} 