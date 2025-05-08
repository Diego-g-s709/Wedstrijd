using Microsoft.Extensions.Logging;

namespace ITC2Wedstrijd
{
    public static class MauiProgram
    {
        public static MauiApp CreateMauiApp()
        {
            var builder = MauiApp.CreateBuilder();
            builder
                .UseMauiApp<App>()
                .ConfigureFonts(fonts =>
                {
                    fonts.AddFont("OpenSans-Regular.ttf", "OpenSansRegular");
                    fonts.AddFont("OpenSans-Semibold.ttf", "OpenSansSemibold");
                });

#if DEBUG
            builder.Logging.AddDebug();
#endif

            builder.Services.AddSingleton<CategorieRepository>();
            builder.Services.AddSingleton<ClubRepository>();
            builder.Services.AddSingleton<SportRepository>();
            builder.Services.AddSingleton<SpelerRepository>();
            builder.Services.AddSingleton<PloegRepository>();
            builder.Services.AddSingleton<IPloegRepository>(sp => sp.GetRequiredService<PloegRepository>());
            builder.Services.AddSingleton<SpelerPloegRepository>();
            builder.Services.AddSingleton<WedstrijdRepository>();
            builder.Services.AddSingleton<TeamTrainerRepository>();
            builder.Services.AddSingleton<ITeamTrainerRepository>(sp => sp.GetRequiredService<TeamTrainerRepository>());

            builder.Services.AddTransient<CategoriePage>();
            builder.Services.AddTransient<ClubPage>();
            builder.Services.AddTransient<SportPage>();
            builder.Services.AddTransient<SpelerPage>();
            builder.Services.AddTransient<PloegPage>();
            builder.Services.AddTransient<ToewijzenPage>();
            builder.Services.AddTransient<MainPage>();
            builder.Services.AddTransient<WedstrijdPage>();
            builder.Services.AddTransient<TeamsApiPage>();
            builder.Services.AddTransient<PloegPerClubPage>();
            builder.Services.AddTransient<SpelersPerPloegPage>();
            builder.Services.AddTransient<TrainerToewijzenPage>();
            builder.Services.AddTransient<WedstrijdOverzichtPage>();

            builder.Services.AddSingleton<CategorieViewModel>();
            builder.Services.AddSingleton<ClubViewModel>();
            builder.Services.AddSingleton<SportViewModel>();
            builder.Services.AddSingleton<SpelerViewModel>();
            builder.Services.AddSingleton<PloegViewModel>();
            builder.Services.AddTransient<ToewijzenViewModel>();
            builder.Services.AddTransient<BaseViewModel>();
            builder.Services.AddTransient<WedstrijdViewModel>();
            builder.Services.AddTransient<TeamsApiViewModel>();
            builder.Services.AddTransient<PloegPerClubViewModel>();
            builder.Services.AddTransient<SpelersPerPloegViewModel>();
            builder.Services.AddTransient<PloegMetSpelerViewModel>();
            builder.Services.AddTransient<TrainerToewijzenViewModel>();
            builder.Services.AddTransient<WedstrijdOverzichtViewModel>();

            return builder.Build();
        }
    }
}