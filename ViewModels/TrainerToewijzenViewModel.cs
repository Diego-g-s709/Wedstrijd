namespace ITC2Wedstrijd.ViewModels
{
    [QueryProperty(nameof(Ploeg), "Ploeg")]
    public partial class TrainerToewijzenViewModel : BaseViewModel
    {
        [ObservableProperty]
        public ObservableCollection<Ploeg> ploegen;
        [ObservableProperty]
        public Ploeg ploeg;

        [ObservableProperty]
        public Ploeg geselecteerdePloeg;
        [ObservableProperty]
        public ObservableCollection<Trainer> beschikbareTrainers;

        [ObservableProperty]
        public ObservableCollection<Trainer> trainersInPloeg;

        private ITeamTrainerRepository _teamTrainerRepository;
        private IPloegRepository _ploegRepository;

        public Trainer ItemBeingDragged;

        public TrainerToewijzenViewModel(ITeamTrainerRepository teamTrainerRepository, IPloegRepository ploegRepository)
        {
            _teamTrainerRepository = teamTrainerRepository;
            _ploegRepository = ploegRepository;
            // Haal de lijst van ploegen op en vul de property 'ploegen'
            Ploegen = new ObservableCollection<Ploeg>(_ploegRepository.PloegOphalen());
        }

        partial void OnPloegChanged(Ploeg value)
        {
            Title = "Trainers toewijzen aan " + value.Naam;
            BeschikbareTrainersOphalen();
            TrainersInPloegOphalen();
        }

        partial void OnGeselecteerdePloegChanged(Ploeg value)
        {
            if (value != null)
            {
                Ploeg = value;
                BeschikbareTrainersOphalen();
                TrainersInPloegOphalen();
            }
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
        public void TrainerInPloegPlaatsen(Trainer trainer)
        {
            if (trainer == null)
            {
                Shell.Current.DisplayAlert("Fout", "Selecteer eerst een trainer!", "OK");
                return;
            }
            var result = _teamTrainerRepository.TrainerInPloegPlaatsen(trainer, Ploeg);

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
        public void TrainerUitPloegHalen(Trainer trainer)
        {
            if (trainer == null)
            {
                Shell.Current.DisplayAlert("Fout", "Selecteer eerst een trainer!", "OK");
                return;
            }
            var result = _teamTrainerRepository.TrainerUitPloegHalen(trainer, Ploeg);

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