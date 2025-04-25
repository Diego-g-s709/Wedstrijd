namespace ITC2Wedstrijd.ViewModels
{
    public partial class WedstrijdViewModel : BaseViewModel
    {
        [ObservableProperty]
        public ObservableCollection<Wedstrijd> wedstrijd;

        private readonly WedstrijdRepository _wedstrijdRepository;

        public WedstrijdViewModel(WedstrijdRepository wedstrijdRepository)
        {
            _wedstrijdRepository = wedstrijdRepository;
            RefreshWedstrijd();
            Title = "Wedstrijden";
        }

        private void RefreshWedstrijd()
        {
            Wedstrijd = new ObservableCollection<Wedstrijd>(_wedstrijdRepository.WedstrijdenOphalen());
        }
    }
}