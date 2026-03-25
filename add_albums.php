<?php include "../connection.php"; ?>
<!doctype html>
<html lang="en">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <title>Manage Albums</title>
</head>
<body>

<h1 class="text-center mt-2">Add Albums</h1>
<div class="container">
    <div class="row">
        <div class="col-8 mx-auto card p-4 shadow-sm">
            <form action="../code.php" method="post" enctype="multipart/form-data">
                <input type="text" placeholder="Enter album Name" class="form-control mt-3" name="album-name" required>
                
                <input type="number" placeholder="Release Year (e.g. 2024)" class="form-control mt-3" name="album_year" required>

                <select name="artist_id" class="form-control mt-3" required>
                    <option value="">Select Artist</option>
                    <?php
                    $artists = mysqli_query($con, "SELECT * FROM artist");
                    while($row = mysqli_fetch_assoc($artists)){
                        echo "<option value='".$row['artist_id']."'>".$row['artist_name']."</option>";
                    }
                    ?>
                </select>

                <input type="file" class="form-control mt-3" name="album_image" required>
                <button type="submit" class="btn btn-info mt-3 w-100" name="add_album">Add Album</button>
            </form>
        </div>
    </div>
</div>

<h1 class="text-center mt-5">View Albums</h1>
<div class="container mb-5">
    <table class="table table-bordered align-middle">
        <thead class="table-dark">
            <tr>
                <th>Id</th>
                <th>Name</th>
                <th>Artist</th>
                <th>Year</th>
                <th>Image</th>
                <th class="text-center">Action</th>
            </tr>
        </thead>
        <tbody>
        <?php
        $query = mysqli_query($con, "SELECT add_albums.*, artist.artist_name 
                                     FROM add_albums 
                                     LEFT JOIN artist ON add_albums.artist_id = artist.artist_id");
        while($value = mysqli_fetch_assoc($query)){
        ?>
            <tr>
                <td><?php echo $value['album_id'];?></td>
                <td><?php echo $value['album_name'];?></td>
                <td><?php echo $value['artist_name'] ?? 'No Artist';?></td>
                <td><?php echo $value['album_year'];?></td>
                <td><img src="../image_upload/<?php echo $value['album_image'];?>" width="50" height="50"></td>
                <td class="text-center">
                    <button class="btn btn-info btn-sm" data-bs-toggle="modal" data-bs-target="#update<?php echo $value['album_id'];?>">Update</button>
                    <button class="btn btn-danger btn-sm" data-bs-toggle="modal" data-bs-target="#del<?php echo $value['album_id'];?>">Delete</button>
                </td>
            </tr>
            <?php } ?>
        </tbody>
    </table>
</div>
</body>
</html>