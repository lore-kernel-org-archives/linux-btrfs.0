Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796206612;
	b=PB9IO+E648B7J35si7FJTUsJ4kQQluFTRbJCyEgvX72Sxmbd0dp473QpYFU816QZkqX7
	 2NqgGp3Aq4ucwcnf5Cy3gTDYms9/OXGra3WiOGBYzg/fZDXzTioMoIPqtDchHYTXl0sAl
	 M8HNAE/ZKLmOHAfTgLmcxHJfWdthJiLQJs1MAF9cjd/Q6U/W5cjBBDKwJNIyEw7QP9n2c
	 S8JZ6reOBmi+t2Rsq2E0/VftnZL6+9kz/mHnuCaUgaZ1BTpLHYlQyiCdpWihCP8COslps
	 35iNKa8ri10p/xjl42XkuNgvM5fUpB7pYDGv0Pl0jE5trgd8lF/oi+mLAZziCLuPiEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796206612;
	h=DMARC-Filter:DKIM-Signature:Subject:Mime-Version:User-Agent:From:
	 Message-Id:Received:Content-Transfer-Encoding:X-Original-From:To:Cc:
	 Date:X-Lms-Return-Path:In-Reply-To:References:Content-Type;
	bh=qKEyyhb98MaqWZn+mXVGHQKA5EORBHl0O0gPJSfpyaI=;
	b=QsLMthQ6XRKO7hsDuEJdh7iv4M12fKSTWVodv0mYecm801VisgeZh/MXIBSLB/70zqau
	 88ePNvbLB3WVEQfEP8kQV3JidTX2cGncmAJd+Uq1S2zpfFoxSDn6PVKfkcya6lYwLAKEn
	 M8m9Xviovqy6VcyOCbKqH5rZAVe0TxalHUMFPxyIbPHOciPXrjKGj5HLP+p6qo19a7lAf
	 KlcbpVv3qKpmZXe+3OnwEpy9SikvxTOEduSmQe0p/Tx+v3KoMwHt4pEKGS4XBO+5Npr+Q
	 ApW3rhK9EMXForuazJ6cjxJRjUUgHJSh5vMLsn2WOsmXpMgjHOJjQyOoyxHb4OraBOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fygo.io;
	spf=pass smtp.mailfrom=fygo.io;
	dkim=pass header.d=fygo-io.20200929.dkim.larksuite.com header.i=@fygo-io.20200929.dkim.larksuite.com header.a=rsa-sha256 header.s=s1 header.b=ElwLB4Ko;
	arc=none smtp.remote-ip=209.127.231.53
Received: from va-2-53.ptr.blmpb.com (va-2-53.ptr.blmpb.com [209.127.231.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6A52606A32F
	for <linux-btrfs@vger.kernel.org>; Wed,  2 Dec 2026 10:16:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6A52606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fygo.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fygo.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fygo-io.20200929.dkim.larksuite.com header.i=@fygo-io.20200929.dkim.larksuite.com header.a=rsa-sha256 header.s=s1 header.b=ElwLB4Ko
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=s1; d=fygo-io.20200929.dkim.larksuite.com; t=1796206607;
  h=from:subject:mime-version:from:date:message-id:subject:to:cc:
 reply-to:content-type:mime-version:in-reply-to:message-id;
 bh=qKEyyhb98MaqWZn+mXVGHQKA5EORBHl0O0gPJSfpyaI=;
 b=ElwLB4Kor3PMUW/GUZD6DKTRtIRTxn2CuziuTLRhNbENBYK96gTZolqYdUA+rsAUJ6myhI
 wNHU2gVV082brT+kMb4osi+BODW+6D09ZK07L8JSjiD/3VZBPyUGASuCwPKpmAAGlk8Xm0
 jQl44OTQ8f8K84ytpTOFZ0QNKpeS/Brj7paxZKJjC49iuTo97AE5vnnsfJuVqFyRlaEwWU
 nM2Qbms3ZGzn11cBMwNbUHAXCrv9L+hNRUI2TxSlfUIrX6SrLncH4DLMVUm2vuRRNZZU+o
 X4Ir2nqW2/tvvBNvcqmGabb3zYGJ8yrPvcp1MiRxyxcfuWk2qT91haQ0t2t9gA==
Subject: Re: [PATCH v4 2/4] btrfs: zoned: recover active non-data block group roles on mount
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
User-Agent: Mozilla Thunderbird
From: "Dongjiang Zhu" <zhudongjiang@fygo.io>
Message-Id: <c73e5adc-5fe5-4cfa-8195-f3e96a5e7ace@fygo.io>
Received: from [192.168.8.64] ([183.34.171.249]) by smtp.larksuite.com with ESMTPS; Wed, 02 Dec 2026 10:16:46 +0000
Content-Transfer-Encoding: quoted-printable
X-Original-From: Dongjiang Zhu <zhudongjiang@fygo.io>
To: "Johannes Thumshirn" <johannes.thumshirn@wdc.com>, 
	<linux-btrfs@vger.kernel.org>
Cc: <naohiro.aota@wdc.com>, <a2jphilipp@gmail.com>
Date: Wed, 2 Dec 2026 18:16:40 +0800
X-Lms-Return-Path: <lba+26b0ff00e+5735c1+vger.kernel.org+zhudongjiang@fygo.io>
In-Reply-To: <c8bf89d9-a93a-481b-a260-b9f4c61a016a@wdc.com>
References: <cover.1795600611.git.zhudongjiang@fygo.io> <c543a0d6c901fa781c6ab2db4db102691183275d.1795600611.git.zhudongjiang@fygo.io> <c8bf89d9-a93a-481b-a260-b9f4c61a016a@wdc.com>
Content-Type: text/plain; charset=UTF-8

=E5=9C=A8 2026/12/2 17:25, Johannes Thumshirn =E5=86=99=E9=81=93:
> On 25.11.26 11:21, Dongjiang Zhu wrote:
>> -void btrfs_check_active_zone_reservation(struct btrfs_fs_info *fs_info)
>> +int btrfs_restore_active_nondata_bgs(struct btrfs_fs_info *fs_info)
>> =C2=A0 {
>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 struct btrfs_fs_devices *fs_devices =3D f=
s_info->fs_devices;
>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 struct btrfs_block_group *block_group;
>> +=C2=A0=C2=A0=C2=A0 struct btrfs_block_group *active_meta_bg =3D NULL;
>> +=C2=A0=C2=A0=C2=A0 struct btrfs_block_group *active_system_bg =3D NULL;
>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 struct btrfs_device *device;
>> +=C2=A0=C2=A0=C2=A0 u64 active_meta_avail =3D 0;
>> +=C2=A0=C2=A0=C2=A0 u64 active_system_avail =3D 0;
>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 /* Reserve zones for normal SINGLE metada=
ta and tree-log block group. */
>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 unsigned int metadata_reserve =3D 2;
>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 /* Reserve a zone for SINGLE system block=
 group. */
>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 unsigned int system_reserve =3D 1;
>> =C2=A0 =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 if (!test_bit(BTRFS_FS_ACTIVE_ZONE=
_TRACKING, &fs_info->flags))
>> -=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 return;
>> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 return 0;
>> =C2=A0 =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 /*
>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 * This function is called from the =
mount context. So, there is no
>> @@ -3165,14 +3225,38 @@ void btrfs_check_active_zone_reservation(struct =
btrfs_fs_info *fs_info)
>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 }
>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 mutex_unlock(&fs_devices->device_list_mut=
ex);
>> =C2=A0 -=C2=A0=C2=A0=C2=A0 /* Release reservation for currently active b=
lock groups. */
>> +=C2=A0=C2=A0=C2=A0 /*
>> +=C2=A0=C2=A0=C2=A0=C2=A0 * Account all active non-data block groups bef=
ore selecting one for each role.
>> +=C2=A0=C2=A0=C2=A0=C2=A0 * Finishing the extra block groups releases th=
eir reservations again.
>> +=C2=A0=C2=A0=C2=A0=C2=A0 */
>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 spin_lock(&fs_info->zone_active_bgs_lock)=
;
>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 list_for_each_entry(block_group, &fs_info=
->zone_active_bgs, active_bg_list) {
>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 struct btrfs_chun=
k_map *map =3D block_group->physical_map;
>> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 struct btrfs_block_group **a=
ctive_bg;
>> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 u64 *active_avail;
>> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 u64 avail;
>> =C2=A0 -=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 if (!(block_group->fl=
ags &
>> -=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0 (BTRFS_BLOCK_GROUP_METADATA | BTRFS_BLOCK_GROUP_SYSTEM)))
>> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 if (block_group->flags & BTR=
FS_BLOCK_GROUP_METADATA) {
>> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 acti=
ve_bg =3D &active_meta_bg;
>> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 acti=
ve_avail =3D &active_meta_avail;
>> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 } else if (block_group->flag=
s & BTRFS_BLOCK_GROUP_SYSTEM) {
>> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 acti=
ve_bg =3D &active_system_bg;
>> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 acti=
ve_avail =3D &active_system_avail;
>> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 } else {
>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0 continue;
>> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 }
>> +
>> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 spin_lock(&block_group->lock=
);
>> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 avail =3D block_group->zone_=
capacity - block_group->alloc_offset;
>> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 spin_unlock(&block_group->lo=
ck);
>> +
>> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 if (!*active_bg || avail > *=
active_avail) {
>> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 if (=
*active_bg)
>> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0 btrfs_put_block_group(*active_bg);
>> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 *act=
ive_bg =3D block_group;
>> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 *act=
ive_avail =3D avail;
>> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 btrf=
s_get_block_group(*active_bg);
>> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 }
>> =C2=A0 =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 for (int i=
 =3D 0; i < map->num_stripes; i++) {
>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0 struct btrfs_device *device =3D map->stripes[i].dev;
>> @@ -3192,7 +3276,11 @@ void btrfs_check_active_zone_reservation(struct b=
trfs_fs_info *fs_info)
>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0 zinfo->reserved_active_zones--;
>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 }
>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 }
>> +=C2=A0=C2=A0=C2=A0 fs_info->active_meta_bg =3D active_meta_bg;
>> +=C2=A0=C2=A0=C2=A0 fs_info->active_system_bg =3D active_system_bg;
>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 spin_unlock(&fs_info->zone_active_bgs_loc=
k);
>=20
> Sorry for hopping in again, but can this be reached with a read only moun=
t?

Hi Johannes,

Many thanks for taking the time to review this. Yes, this path
is also reached on a read-only mount, so the unconditional zone
finishing is a problem.

Your recent work overlaps with patch 1, and I also saw your work
on offline recovery for extra active zones. If you're interested,
please feel free to address the issue described in patch 2 as
part of your work. I'd really appreciate it. Also, many thanks
for all your recent work on zoned support.

Would it make sense to submit patches 3 and 4 separately for now?
They address independent issues.

Thanks,
Dongjiang
