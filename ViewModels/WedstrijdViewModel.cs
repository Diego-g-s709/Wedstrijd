namespace ITC2Wedstrijd.ViewModels
{
    public partial class WedstrijdViewModel : BaseViewModel
    {
        [ObservableProperty]
        private ObservableCollection<Wedstrijd> wedstrijden;

        [ObservableProperty]
        private ObservableCollection<Ploeg> ploegen;

        [ObservableProperty]
        private Wedstrijd selectedWedstrijd;

        [ObservableProperty]
        private string actieLabel = "Nieuwe wedstrijd toevoegen";

        private readonly IWedstrijdRepository _wedstrijdRepository;
        private readonly IPloegRepository _ploegRepository;

        public WedstrijdViewModel(IWedstrijdRepository wedstrijdRepository, IPloegRepository ploegRepository)
        {
            _wedstrijdRepository = wedstrijdRepository;
            _ploegRepository = ploegRepository;
            RefreshWedstrijden();
            Ploegen = new ObservableCollection<Ploeg>(_ploegRepository.PloegOphalen());
            SelectedWedstrijd = new Wedstrijd { Datum = DateTime.Now };
            Title = "Wedstrijd";
        }

        private void RefreshWedstrijden()
        {
            Wedstrijden = new ObservableCollection<Wedstrijd>(_wedstrijdRepository.WedstrijdenOphalen());
        }

        partial void OnSelectedWedstrijdChanged(Wedstrijd value)
        {
            if (value.Id == 0)
            {
                ActieLabel = "Nieuwe wedstrijd toevoegen";
            }
            else
            {
                ActieLabel = "Wedstrijd wijzigen";
            }
        }

        [RelayCommand]
        public void Toevoegen()
        {
            if (!ValidateWedstrijd()) return;

            SelectedWedstrijd.PloegId1 = SelectedWedstrijd.Ploeg1?.Id ?? 0;
            SelectedWedstrijd.PloegId2 = SelectedWedstrijd.Ploeg2?.Id ?? 0;

            var result = _wedstrijdRepository.ToevoegenWedstrijd(SelectedWedstrijd);
            if (result)
            {
                RefreshWedstrijden();
                SelectedWedstrijd = new Wedstrijd { Datum = DateTime.Now };
            }
            else
            {
                Shell.Current.DisplayAlert("Fout", "Er is een fout opgetreden bij het toevoegen van de wedstrijd", "OK");
            }
        }

        [RelayCommand]
        public void Wijzigen()
        {
            if (!ValidateWedstrijd()) return;

            SelectedWedstrijd.PloegId1 = SelectedWedstrijd.Ploeg1?.Id ?? 0;
            SelectedWedstrijd.PloegId2 = SelectedWedstrijd.Ploeg2?.Id ?? 0;

            var result = _wedstrijdRepository.WijzigenWedstrijd(SelectedWedstrijd);
            if (result)
            {
                RefreshWedstrijden();
                SelectedWedstrijd = new Wedstrijd { Datum = DateTime.Now };
            }
            else
            {
                Shell.Current.DisplayAlert("Fout", "Er is een fout opgetreden bij het wijzigen van de wedstrijd", "OK");
            }
        }

        [RelayCommand]
        public void Verwijderen()
        {
            var result = _wedstrijdRepository.VerwijderenWedstrijd(SelectedWedstrijd.Id);
            if (result)
            {
                RefreshWedstrijden();
                SelectedWedstrijd = new Wedstrijd { Datum = DateTime.Now };
            }
            else
            {
                Shell.Current.DisplayAlert("Fout", "Er is een fout opgetreden bij het verwijderen van de wedstrijd", "OK");
            }
        }

        [RelayCommand]
        public void Deselecteren()
        {
            SelectedWedstrijd = new Wedstrijd { Datum = DateTime.Now };
        }

        private bool ValidateWedstrijd()
        {
            if (SelectedWedstrijd.Ploeg1 == null || SelectedWedstrijd.Ploeg2 == null)
            {
                Shell.Current.DisplayAlert("Fout", "Selecteer twee verschillende ploegen", "OK");
                return false;
            }

            if (SelectedWedstrijd.Ploeg1.Id == SelectedWedstrijd.Ploeg2.Id)
            {
                Shell.Current.DisplayAlert("Fout", "Ploeg 1 en Ploeg 2 mogen niet dezelfde zijn", "OK");
                return false;
            }

            if (SelectedWedstrijd.Datum.Date < DateTime.Now.Date)
            {
                Shell.Current.DisplayAlert("Fout", "De datum van de wedstrijd mag niet in het verleden liggen", "OK");
                return false;
            }

            if (SelectedWedstrijd.UitslagPloeg1 < 0 || SelectedWedstrijd.UitslagPloeg2 < 0)
            {
                Shell.Current.DisplayAlert("Fout", "Uitslagen mogen niet negatief zijn", "OK");
                return false;
            }

            return true;
        }
    }
}