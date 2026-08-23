# To create "s3 bucket"
resource "aws_s3_bucket" "s3" {
  bucket = var.BUCKETNAME

  tags = {
    Name = var.BUCKETNAME
  }
}

# # To make "s3 bucket" => (private) [NOT publicly accessible]
# resource "aws_s3_bucket_acl" "s3-acl" {
#   bucket = aws_s3_bucket.s3.id
#   acl    = "private"
# }

# To create "k10-user" for kasten
resource "aws_iam_user" "k10-user" {
  name = var.user
  path = "/system/"

  tags = {
    tag-key = var.user
  }
}

# To create "AWS Access Key" for "k10-user"
resource "aws_iam_access_key" "k10-user" {
  user = aws_iam_user.k10-user.name
}

# To create a policy (give permissions) for "k10-user", so it can edit "s3 bucket"
resource "aws_iam_user_policy" "k10-user_policy" {
  name = var.user_policy
  user = aws_iam_user.k10-user.name

  policy = jsonencode({
    "Version": "2012-10-17",
    "Statement": [
        {
            "Sid": "VisualEditor0",
            "Effect": "Allow",
            "Action": "s3:*",
            "Resource": "*"
        }
    ]
  })
}