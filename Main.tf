module "dev-infra" {
    source = "./Infra app"
    env ="dev"
    bucket_name ="infra-module-app-s3-bucket"
    ec2_ami_id="ami-03db9d0d2480429f1"
    volume_type="gp3"
    instance_count="1"
    instance_type="t3.micro"
    hash_key="LockID"
    dynamo_bucket_name="infra-app-dynamo-bucket"
}

module "stage-infra" {
    source = "./Infra app"
    env ="stage"
    bucket_name ="infra-module-app-s3-bucket"
    ec2_ami_id="ami-03db9d0d2480429f1"
    volume_type="gp3"
    instance_count="2"
    instance_type="t3.micro"
    hash_key="LockID"
    dynamo_bucket_name="infra-app-dynamo-bucket"

}

module "prd-infra" {
    source = "./Infra app"
    env ="prd"
    bucket_name ="infra-module-app-s3-bucket"
    ec2_ami_id="ami-03db9d0d2480429f1"
    volume_type="gp3"
    instance_count="3"
    instance_type="t3.micro"
    hash_key="LockID"
    dynamo_bucket_name="infra-app-dynamo-bucket"

}
