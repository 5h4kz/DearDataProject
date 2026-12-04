class Song{
    
    String name;
    String mood;
    String genre;
    int duration;

    float radius;
    

    Song(String n, String m, String g, int d, float r){

        name = n;
        mood = m;
        genre = g;
        duration = d;
        radius = r;
        

    }
     void displaySong(){

        if (mood.equalsIgnoreCase("Energised")){
            fill(#FF0000);
        } else if (mood.equalsIgnoreCase("Chill")){
            fill(#8700FF);
        } else if (mood.equalsIgnoreCase("Nostalgic")){
            fill(#00FF0A);
        } else if (mood.equalsIgnoreCase("Relaxed")){
            fill(#00CEFF);
        } else if (mood.equalsIgnoreCase("Hopeless")){
            fill(#ED00FF);
        } else if (mood.equalsIgnoreCase("Confident")){
            fill(#8C9D47);
        } else if (mood.equalsIgnoreCase("Thoughts")){
            fill(#FF9D08);
        } else if(mood.equalsIgnoreCase("Bittersweet")){
            fill(#E05B56);
        }

        ellipse(150,0,10,10);
        

    }
}