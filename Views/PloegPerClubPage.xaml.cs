namespace ITC2Wedstrijd.Views;

public partial class PloegPerClubPage : ContentPage
{
    public PloegPerClubPage(PloegPerClubViewModel vm)
    {
        InitializeComponent();
        BindingContext = vm;
    }
}