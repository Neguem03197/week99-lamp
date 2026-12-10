resource "aws_route53_record" "rc1" {
    zone_id = "Z02697043DJMMCXO1TND8"
    type = "A"
    ttl = "300"
    name = "statistic.umakeit.blog"
    records = [ aws_lightsail_instance.server1.public_ip_address ]
}