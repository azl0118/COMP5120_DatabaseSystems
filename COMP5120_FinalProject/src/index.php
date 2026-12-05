<?php
$sql = "";
$message = "";
$error = "";
$columns = [];
$rows = [];

// escape output before displaying it in HTML
function escape($value) {
    return htmlspecialchars(
        (string)$value,
        ENT_QUOTES,
        "UTF-8"
    );
}

// process submitted SQL statements
if ($_SERVER["REQUEST_METHOD"] === "POST") {
    $sql = trim($_POST["sql"] ?? "");

    if ($sql === "") {
        $error = "Please enter a SQL statement.";
    }
    // block statements containing the DROP keyword
    elseif (preg_match('/\bDROP\b/i', $sql)) {
        $error = "DROP statements are not allowed.";
    }
    else {
        try {
            // connect to the database
            require "db_config.php";

            // execute a single SQL statement
            $result = $conn->query($sql);

            // handle statements that return results
            if ($result instanceof mysqli_result) {

                // retrieve column names
                foreach ($result->fetch_fields() as $field) {
                    $columns[] = $field->name;
                }

                // retrieve result rows
                while ($row = $result->fetch_row()) {
                    $rows[] = $row;
                }

                $message = count($rows) .
                    " row(s) retrieved.";

                $result->free();
            }
            else {
                // identify the type of SQL statement
                $affected = $conn->affected_rows;

                if (preg_match('/^\s*CREATE\b/i', $sql)) {
                    $message = "Table created successfully.";
                }
                elseif (preg_match('/^\s*INSERT\b/i', $sql)) {
                    $message = "$affected row(s) inserted.";
                }
                elseif (preg_match('/^\s*UPDATE\b/i', $sql)) {
                    $message = "$affected row(s) updated.";
                }
                elseif (preg_match('/^\s*DELETE\b/i', $sql)) {
                    $message = "$affected row(s) deleted.";
                }
                else {
                    $message = "SQL executed successfully.";
                }
            }

            $conn->close();
        }
        catch (mysqli_sql_exception $e) {
            $error = "SQL Error: " . $e->getMessage();
        }
    }
}
?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>Bookstore Database - Adam Lee</title>

    <link rel="stylesheet" href="style.css">
</head>

<body>

<header>
    <h1>Bookstore Database</h1>
    <p>Adam Lee | COMP 5120 - Database Systems I</p>
    <p>Auburn University | Fall 2026</p>
</header>

<main>

    <section class="panel">
        <h2>SQL Query Interface</h2>

        <p>Enter a SQL statement below to query the database.</p>

        <form method="POST">

            <textarea
                name="sql"
                placeholder="SELECT * FROM db_book;"
                required
            ><?= escape($sql) ?></textarea>

            <div class="buttons">
                <button type="submit">
                    Execute Query
                </button>

                <a href="index.php" class="clear-button">
                    Clear
                </a>
            </div>

        </form>
    </section>

    <?php if ($error !== ""): ?>
        <div class="error">
            <?= escape($error) ?>
        </div>
    <?php endif; ?>

    <?php if ($message !== ""): ?>
        <div class="success">
            <?= escape($message) ?>
        </div>
    <?php endif; ?>

    <?php if (!empty($columns)): ?>

        <section class="panel">
            <h2>Query Results</h2>

            <div class="table-container">
                <table>

                    <thead>
                        <tr>
                            <?php foreach ($columns as $column): ?>
                                <th><?= escape($column) ?></th>
                            <?php endforeach; ?>
                        </tr>
                    </thead>

                    <tbody>
                        <?php foreach ($rows as $row): ?>
                            <tr>
                                <?php foreach ($row as $value): ?>
                                    <td>
                                        <?= escape($value ?? "NULL") ?>
                                    </td>
                                <?php endforeach; ?>
                            </tr>
                        <?php endforeach; ?>
                    </tbody>

                </table>
            </div>
        </section>

    <?php endif; ?>

</main>

<footer>
    COMP 5120 - Term Project | Adam Lee
</footer>

</body>
</html>