namespace ITC2Wedstrijd.ViewModels
{
    public partial class TrainerToewijzenViewModel : BaseViewModel
    {
        [ObservableProperty]
        Ploeg ploeg;

        [ObservableProperty]
        public ObservableCollection<Trainer> beschikbareTrainers;

        [ObservableProperty]
        public ObservableCollection<Trainer> trainersInPloeg;

        private ITeamTrainerRepository _teamTrainerRepository;

        public Trainer ItemBeingDragged;

        public TrainerToewijzenViewModel(ITeamTrainerRepository teamTrainerRepository)
        {
            _teamTrainerRepository = teamTrainerRepository;
        }

        partial void OnPloegChanged(Ploeg value)
        {
            Title = "Trainers toewijzen aan " + value.Naam;
            BeschikbareTrainersOphalen();
            TrainersInPloegOphalen();
        }

        public void BeschikbareTrainersOphalen()
        {
            BeschikbareTrainers = new ObservableCollection<Trainer>(_teamTrainerRepository.BeschikbareTrainerOphalen(Ploeg));
        }

        public void TrainersInPloegOphalen()
        {
            TrainersInPloeg = new ObservableCollection<Trainer>(_teamTrainerRepository.TrainerInPloegOphalen(Ploeg));
        }

        [RelayCommand]
        public void TrainerInPloegPlaatsen()
        {
            var result = _teamTrainerRepository.TrainerInPloegPlaatsen(ItemBeingDragged, Ploeg);

            if (result)
            {
                BeschikbareTrainersOphalen();
                TrainersInPloegOphalen();
            }
            else
            {
                Shell.Current.DisplayAlert("Fout", "Er is een fout opgetreden bij het toevoegen van de trainer aan de ploeg", "OK");
            }
        }

        [RelayCommand]
        public void TrainerUitPloegHalen()
        {
            var result = _teamTrainerRepository.TrainerUitPloegHalen(ItemBeingDragged, Ploeg);

            if (result)
            {
                BeschikbareTrainersOphalen();
                TrainersInPloegOphalen();
            }
            else
            {
                Shell.Current.DisplayAlert("Fout", "Er is een fout opgetreden bij het verwijderen van de trainer uit de ploeg", "OK");
            }
        }
    }
} 