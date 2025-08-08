<?php

session_unset("telah-login");
session_unset("sport_username");
session_unset("sport_password");
session_unset("sport_id");
session_unset("sport_level");
echo "<meta http-equiv=Refresh content=0;url=../login.php>";

?>