namespace ITC2Wedstrijd.ViewModels
{
    public partial class WedstrijdViewModel : BaseViewModel
    {
        [ObservableProperty]
        public ObservableCollection<Wedstrijd> wedstrijd;

        [ObservableProperty]
        public ObservableCollection<Ploeg> ploegen;

        [ObservableProperty]
        public Wedstrijd selectedWedstrijd;

        [ObservableProperty]
        public string actieLabel = "Nieuwe wedstrijd toevoegen";

        [ObservableProperty]
        private string foutmelding;

        private readonly WedstrijdRepository _wedstrijdRepository;
        private readonly PloegRepository _ploegRepository;

        public WedstrijdViewModel(WedstrijdRepository wedstrijdRepository, PloegRepository ploegRepository)
        {
            _wedstrijdRepository = wedstrijdRepository;
            _ploegRepository = ploegRepository;
            RefreshData();
            SelectedWedstrijd = new Wedstrijd { Datum = DateTime.Today };
            Title = "Wedstrijden";
        }

        private void RefreshData()
        {
            Ploegen = new ObservableCollection<Ploeg>(_ploegRepository.PloegOphalen());
            var wedstrijden = _wedstrijdRepository.WedstrijdenOphalen().ToList();
            foreach (var wedstrijd in wedstrijden)
            {
                wedstrijd.Ploeg1 = Ploegen.FirstOrDefault(p => p.Id == wedstrijd.PloegId1);
                wedstrijd.Ploeg2 = Ploegen.FirstOrDefault(p => p.Id == wedstrijd.PloegId2);
            }
            Wedstrijd = new ObservableCollection<Wedstrijd>(wedstrijden);
        }

        [RelayCommand]
        public void Toevoegen()
        {
            if (!ValideerWedstrijd()) return;

            SelectedWedstrijd.PloegId1 = SelectedWedstrijd.Ploeg1.Id;
            SelectedWedstrijd.PloegId2 = SelectedWedstrijd.Ploeg2.Id;

            var result = _wedstrijdRepository.ToevoegenWedstrijd(SelectedWedstrijd);

            if (result)
            {
                RefreshData();
                SelectedWedstrijd = new Wedstrijd { Datum = DateTime.Today };
                Foutmelding = string.Empty;
            }
            else
            {
                Foutmelding = "Er is een fout opgetreden bij het toevoegen van de wedstrijd.";
            }
        }

        [RelayCommand]
        public void Wijzigen()
        {
            if (!ValideerWedstrijd()) return;

            SelectedWedstrijd.PloegId1 = SelectedWedstrijd.Ploeg1.Id;
            SelectedWedstrijd.PloegId2 = SelectedWedstrijd.Ploeg2.Id;

            var result = _wedstrijdRepository.WijzigenWedstrijd(SelectedWedstrijd);

            if (result)
            {
                RefreshData();
                SelectedWedstrijd = new Wedstrijd { Datum = DateTime.Today };
                Foutmelding = string.Empty;
            }
            else
            {
                Foutmelding = "Er is een fout opgetreden bij het wijzigen van de wedstrijd.";
            }
        }

        [RelayCommand]
        public void Verwijderen()
        {
            var result = _wedstrijdRepository.VerwijderenWedstrijd(SelectedWedstrijd.Id);

            if (result)
            {
                RefreshData();
                SelectedWedstrijd = new Wedstrijd();
                Foutmelding = string.Empty;
            }
            else
            {
                Foutmelding = "Er is een fout opgetreden bij het verwijderen van de wedstrijd.";
            }
        }

        [RelayCommand]
        public void Deselecteren()
        {
            SelectedWedstrijd = new Wedstrijd { Datum = DateTime.Today };
        }

        partial void OnSelectedWedstrijdChanged(Wedstrijd value)
        {
            if (value == null) return;

            if (value.Id == 0)
            {
                ActieLabel = "Nieuwe wedstrijd toevoegen";
            }
            else
            {
                ActieLabel = "Wedstrijd wijzigen";
            }
        }

        private bool ValideerWedstrijd()
        {
            Foutmelding = string.Empty;
            if (SelectedWedstrijd.Ploeg1 == null)
                Foutmelding += "Ploeg1 mag niet leeg zijn.\n";
            if (SelectedWedstrijd.Ploeg2 == null)
                Foutmelding += "Ploeg2 mag niet leeg zijn.\n";
            if (SelectedWedstrijd.Ploeg1 != null && SelectedWedstrijd.Ploeg2 != null && SelectedWedstrijd.Ploeg1.Id == SelectedWedstrijd.Ploeg2.Id)
                Foutmelding += "Ploeg 1 moet verschillend zijn van ploeg 2.\n";
            return string.IsNullOrEmpty(Foutmelding);
        }
    }
}