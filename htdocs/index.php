<?php // Script 13.11 - index.php
/* This is the home page for this site. It displays:
- The most recent quote (default)
- OR, a random quote
- OR, a random favorite quote */

// Include the header:
include('templates/header.html');

// Need the database connection:
include('../mysqli_connect.php');

// Define the query...
// Change the particulars depending upon values passed in the URL:
$invalidQuoteId = false;
if (isset($_GET['id'])) {
	$quoteId = filter_var($_GET['id'], FILTER_VALIDATE_INT, array('options' => array('min_range' => 1)));
	if ($quoteId === false) {
		$invalidQuoteId = true;
	} else {
		$query = "SELECT id, quote, source, favorite FROM quotes WHERE id=$quoteId LIMIT 1";
	}
} elseif (isset($_GET['random'])) {
	$query = 'SELECT id, quote, source, favorite FROM quotes ORDER BY RAND() DESC LIMIT 1';
} elseif (isset($_GET['favorite'])) {
	$query = 'SELECT id, quote, source, favorite FROM quotes WHERE favorite=1 ORDER BY RAND() DESC LIMIT 1';
} else {
	$query = 'SELECT id, quote, source, favorite FROM quotes ORDER BY date_entered DESC, id DESC LIMIT 1';
}

// Run the query:
if ($invalidQuoteId) {
	print '<p class="error">The requested quote could not be found.</p>';
} elseif ($result = mysqli_query($dbc, $query)) {

	// Retrieve the returned record:
	$row = mysqli_fetch_assoc($result);

	if ($row) {
		// Print the record:
		print "<article class=\"quote-card\"><blockquote>{$row['quote']}</blockquote><p class=\"quote-source\">{$row['source']}";

		// Is this a favorite?
		if ($row['favorite'] == 1) {
			print ' <span class="favorite-badge">Favorite</span>';
		}

		// Complete the quote source:
		print '</p>';

		// If the admin is logged in, display admin links for this record:
		if (is_administrator()) {
			print "<p class=\"quote-actions\"><a href=\"edit_quote.php?id={$row['id']}\">Edit</a>
			<a href=\"delete_quote.php?id={$row['id']}\">Delete</a>
			</p>";
		}

		print '</article>';

		// Find adjacent quotes, wrapping at either end of the newest-to-oldest order.
		$navigationQuery = 'SELECT id FROM quotes ORDER BY date_entered DESC, id DESC';
		if ($navigationResult = mysqli_query($dbc, $navigationQuery)) {
			$quoteIds = array();
			while ($idRow = mysqli_fetch_assoc($navigationResult)) {
				$quoteIds[] = (int) $idRow['id'];
			}

			$currentPosition = array_search((int) $row['id'], $quoteIds, true);
			$quoteCount = count($quoteIds);
			$olderQuoteId = ($currentPosition !== false && $quoteCount > 0)
				? $quoteIds[($currentPosition + 1) % $quoteCount] : false;
			$newerQuoteId = ($currentPosition !== false && $quoteCount > 0)
				? $quoteIds[($currentPosition - 1 + $quoteCount) % $quoteCount] : false;

			print '<nav class="quote-navigation" aria-label="Quote navigation">';
			if ($olderQuoteId !== false) {
				print '<a class="quote-nav-link" href="index.php?id=' . $olderQuoteId . '" aria-label="Back one quote"><span class="direction-icon direction-icon-back" aria-hidden="true"></span><span>Back</span></a>';
			} else {
				print '<span class="quote-nav-link is-disabled" aria-disabled="true"><span class="direction-icon direction-icon-back" aria-hidden="true"></span><span>Back</span></span>';
			}

			if ($newerQuoteId !== false) {
				print '<a class="quote-nav-link" href="index.php?id=' . $newerQuoteId . '" aria-label="Forward one quote"><span>Forward</span><span class="direction-icon direction-icon-forward" aria-hidden="true"></span></a>';
			} else {
				print '<span class="quote-nav-link is-disabled" aria-disabled="true"><span>Forward</span><span class="direction-icon direction-icon-forward" aria-hidden="true"></span></span>';
			}
			print '</nav>';
		} else {
			print '<p class="error">Could not load quote navigation because: ' . mysqli_error($dbc) . '.</p>';
		}
	} else {
		print '<p class="error">No quote was found.</p>';
	}

} else { // Query didn't run.
	print '<p class="error">Could not retrieve the data because:<br>' . mysqli_error($dbc) . '.</p><p>The query being run was: ' . $query . '</p>';
} // End of query IF.

mysqli_close($dbc); // Close the connection.

print '<nav class="site-links" aria-label="Site links"><a href="index.php">Latest</a> <a href="index.php?random=true">Random</a> <a href="index.php?favorite=true">Favorite</a> <a href="about.php">About the Author</a></nav>';

include('templates/footer.html'); // Include the footer.
?>