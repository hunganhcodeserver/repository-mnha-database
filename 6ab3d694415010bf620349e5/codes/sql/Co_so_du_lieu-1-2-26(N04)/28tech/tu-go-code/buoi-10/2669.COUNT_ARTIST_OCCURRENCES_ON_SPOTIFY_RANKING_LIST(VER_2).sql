select artist, count(*) occurrences
from Spotify
group by artist
order by occurrences DESC, artist