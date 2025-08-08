TYPE=TRIGGERS
triggers='CREATE DEFINER=`root`@`localhost` TRIGGER `after_insert_member` AFTER INSERT ON `member` FOR EACH ROW BEGIN\n    INSERT INTO alternatif_saw (id_member, nama)\n    VALUES (NEW.id_member, NEW.member);\nEND' 'CREATE DEFINER=`root`@`localhost` TRIGGER `after_update_member` AFTER UPDATE ON `member` FOR EACH ROW BEGIN\n    UPDATE alternatif_saw\n    SET nama = NEW.member\n    WHERE id_member = NEW.id_member;\nEND'
sql_modes=524288 524288
definers='root@localhost' 'root@localhost'
client_cs_names='utf8mb4' 'utf8mb4'
connection_cl_names='utf8mb4_general_ci' 'utf8mb4_general_ci'
db_cl_names='latin1_swedish_ci' 'latin1_swedish_ci'
