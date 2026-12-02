Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796206325;
	b=pi60v7Us3WwUy6vF205eVxIRj5vx1JhBtIKT0T/6ot/OKh8jpG/ZDPB/uMYwEB0gxsRF
	 ms9BDleKUOnEc4wShIMrXJC6THV2F8e1u5B9Wk35XgcXy1ohm4eB9Qc0w9VyhQTvPCk/E
	 7lNYFc39gRTpyvuuL+G5+9jAauD+JafxdWLf570kJbHm6qUv/p/oI4QvjiNXS8qEaqcl/
	 lBkYYfWdBwS2oe73Z8eZvskm+/pbqNFxYnyI5TPJJIya9Ua1irYdbN0liS05LtrtmdJQD
	 uV7iZ771WcI9u24kjvnhtBpzkOLKeiMBpY74rU4nuFpvkCvU1shgUq9tfjnLzo/3KoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796206325;
	h=DMARC-Filter:DKIM-Signature:User-Agent:From:Subject:Content-Type:
	 References:Message-Id:X-Lms-Return-Path:Content-Transfer-Encoding:
	 Received:To:Cc:Mime-Version:Date:X-Original-From:In-Reply-To;
	bh=UjzSEf/RKNemIVLbSM7wpW8+PXfPyjCX6yLMG0ekuTw=;
	b=bQgTZgGj+3CLzCvb0XTqkf+1/Q4Qp/BXbZ4UQKCjbht7EqDRGdlYMA05YMlJ51S555fe
	 tHMPS9v/tfBvPleoWceck86utlgOYjuNRxPCUnI3FgLLNYTu6ENy2UP5g6AzCLwn6APqo
	 GsvJH9CNvP1QRrKZjT1U7NXZUK5HdrAuz8u7svPOU+VpOkcbWkLEpLaFjOdCfuuhJH4MS
	 uNWK2X/ZU5sBh6nDPcsqYqa/YbkV0wO5uKPQr/QRqy8lOiAinffVVpxjgkuPSq52bMCcl
	 JKR3xL6bpaondR13mTp/TMU24ngUsukbnTkWcSgaaOR2F1/S3K9j2mViHvcaK9ixJMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fygo.io;
	spf=pass smtp.mailfrom=fygo.io;
	dkim=pass header.d=fygo-io.20200929.dkim.larksuite.com header.i=@fygo-io.20200929.dkim.larksuite.com header.a=rsa-sha256 header.s=s1 header.b=GSgfMs3C;
	arc=none smtp.remote-ip=209.127.231.48
Received: from va-2-48.ptr.blmpb.com (va-2-48.ptr.blmpb.com [209.127.231.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FB9A606A323
	for <linux-btrfs@vger.kernel.org>; Wed,  2 Dec 2026 10:12:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FB9A606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fygo.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fygo.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fygo-io.20200929.dkim.larksuite.com header.i=@fygo-io.20200929.dkim.larksuite.com header.a=rsa-sha256 header.s=s1 header.b=GSgfMs3C
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=s1; d=fygo-io.20200929.dkim.larksuite.com; t=1796206313;
  h=from:subject:mime-version:from:date:message-id:subject:to:cc:
 reply-to:content-type:mime-version:in-reply-to:message-id;
 bh=UjzSEf/RKNemIVLbSM7wpW8+PXfPyjCX6yLMG0ekuTw=;
 b=GSgfMs3CZTk6sT/csFOD6TaczhtpY2HCViPIEgvAzth+P/P4ma3cvLiTJwrwhbf+SERgcj
 nOYmQ20hDkJZYvum3ulSWimfvdj4mx0G09yPvLKDJUbji7zRMcM4nsyOnNQfQOiYyr+sXi
 4d0ucDeFQrj6cjpTQf56gOnqVhmGBUj6SKmfb8BaNjQ2fzDktCdfdpdwYUum1pJfCWMf4b
 8kTMcTsDjgVxdb/GbM0MX4f2i6C84R8aHiB0ykFy3pCbESwpHZffkWy3cOd2dZb4GwXgCi
 Y2TlKBvH4FqNAfnZNCjZ1sdKOm1sBTSQBlkrm0Kc+GIWsgAX6gUFQJp0rd/WyA==
User-Agent: Mozilla Thunderbird
From: "Dongjiang Zhu" <zhudongjiang@fygo.io>
Subject: Re: [PATCH v4 0/4] btrfs: zoned: fix active-zone accounting and transitions
Content-Type: text/plain; charset=UTF-8
References: <cover.1795600611.git.zhudongjiang@fygo.io> <CAD=K2o9Pr8xBH_+ZYZM6vxCzaA_TVjHCd+oSLw+YsQ+qP5vHzw@mail.gmail.com> <5d809bb5-9808-4313-8a16-fd9e3bb5ec8d@fygo.io> <CAD=K2o_18N+S2ttq-rWBoxQ1Jww6LFro7Wrd7DoUtHaOBE15QA@mail.gmail.com>
Message-Id: <80361245-d1f5-4386-93dc-6c582a339339@fygo.io>
X-Lms-Return-Path: <lba+26b0feee9+422a7d+vger.kernel.org+zhudongjiang@fygo.io>
Content-Transfer-Encoding: quoted-printable
Received: from [192.168.8.64] ([183.34.171.249]) by smtp.larksuite.com with ESMTPS; Wed, 02 Dec 2026 10:11:52 +0000
To: "Jochen Philipp" <a2jphilipp@gmail.com>
Cc: <linux-btrfs@vger.kernel.org>, <johannes.thumshirn@wdc.com>, 
	<naohiro.aota@wdc.com>
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Date: Wed, 2 Dec 2026 18:11:46 +0800
X-Original-From: Dongjiang Zhu <zhudongjiang@fygo.io>
In-Reply-To: <CAD=K2o_18N+S2ttq-rWBoxQ1Jww6LFro7Wrd7DoUtHaOBE15QA@mail.gmail.com>

=E5=9C=A8 2026/11/30 23:00, Jochen Philipp =E5=86=99=E9=81=93:
> Hi Dongjiang,
>=20
> I tested your standalone patch 4 diff on btrfs for-next 80bef0a
> (7.4.0-rc5-p4+, untainted). Note: the diff came through with
> tabs converted to spaces, so I had to apply it with
> git apply --ignore-whitespace.
>=20
> Results:
> - after reboot into this kernel and mount: 126 closed zones
>   (all previously open zones had become closed by the power cycle)
> - copied ~317 GB via rsync from a USB disk, no btrfs messages
> - afterwards: 5 closed + 121 implicitly open =3D 126 active zones,
>   i.e. it stayed below max_open_zones=3D128 and kept working
> - umount, btrfs check --readonly: no error found
> - mounted again, stays rw
>=20
> One correction to my earlier reports: I only counted closed
> zones back then, not open ones. So "closed zones dropped from 124
> to 5" most likely meant the zones went from closed to open again,
> not that they were finished. Sorry for the confusion.
>=20
> The fs is now at ~88% full, so I can't do many more large write
> tests on it.
>=20
> If it helps:
> Tested-by: Jochen Philipp <a2jphilipp@gmail.com>
>=20
> Thanks for your work on this
> Jochen
>=20

Hi Jochen,

Many thanks for testing this and for the detailed results!

I'm considering submitting patches 3 and 4 separately from the
rest of the series. I'll prepare and send them out soon.

Thanks,
Dongjiang


> Am Mo., 30. Nov. 2026 um 08:09 Uhr schrieb Dongjiang Zhu <zhudongjiang@fy=
go.io>:
>>
>> Hi Jochen,
>>
>> Thank you very much for offering to do more testing.
>>
>> I suspect the issue you encountered is the race addressed by
>> patch 4. Would you be willing to test the standalone diff below?
>>
>> Some of Johannes's recent zoned work overlaps with patches 1 and 2
>> and may address the same issues. I may therefore submit patches 3
>> and 4 separately, as they address independent problems.
>>
>> The diff is based on btrfs for-next at 80bef0a:
>> https://github.com/btrfs/linux/tree/for-next
>>
>> I've checked that it builds.
>>
>> Thanks,
>> Dongjiang
>>
>>
>> --------------------- git diff -----------------------------
>>
>> diff --git a/fs/btrfs/block-group.h b/fs/btrfs/block-group.h
>> index d567ed822e55..31aca6424d54 100644
>> --- a/fs/btrfs/block-group.h
>> +++ b/fs/btrfs/block-group.h
>> @@ -88,6 +88,7 @@ enum btrfs_block_group_flags {
>>         BLOCK_GROUP_FLAG_NEW,
>>         BLOCK_GROUP_FLAG_FULLY_REMAPPED,
>>         BLOCK_GROUP_FLAG_STRIPE_REMOVAL_PENDING,
>> +       BLOCK_GROUP_FLAG_ZONE_FINISHING,
>>  };
>>
>>  enum btrfs_caching_type {
>> diff --git a/fs/btrfs/zoned.c b/fs/btrfs/zoned.c
>> index 0277b2a48a73..1eabd2a9b882 100644
>> --- a/fs/btrfs/zoned.c
>> +++ b/fs/btrfs/zoned.c
>> @@ -2574,6 +2574,7 @@ static int do_zone_finish(struct btrfs_block_group=
 *block_group, bool fully_writ
>>                         (BTRFS_BLOCK_GROUP_METADATA | BTRFS_BLOCK_GROUP_=
SYSTEM));
>>         struct btrfs_dev_replace *dev_replace =3D &fs_info->dev_replace;
>>         enum btrfs_raid_types index;
>> +       bool bg_ro =3D false;
>>         bool zones_full;
>>         int failed =3D 0;
>>         int ret =3D 0;
>> @@ -2585,6 +2586,11 @@ static int do_zone_finish(struct btrfs_block_grou=
p *block_group, bool fully_writ
>>                 return 0;
>>         }
>>
>> +       if (test_bit(BLOCK_GROUP_FLAG_ZONE_FINISHING, &block_group->runt=
ime_flags)) {
>> +               spin_unlock(&block_group->lock);
>> +               goto wait_finish;
>> +       }
>> +
>>         /* Check if we have unwritten allocated space */
>>         if (is_metadata &&
>>             block_group->start + block_group->alloc_offset > block_group=
->meta_write_pointer) {
>> @@ -2609,6 +2615,7 @@ static int do_zone_finish(struct btrfs_block_group=
 *block_group, bool fully_writ
>>                 ret =3D btrfs_inc_block_group_ro(block_group, false);
>>                 if (ret)
>>                         return ret;
>> +               bg_ro =3D true;
>>
>>                 /* Ensure all writes in this block group finish */
>>                 btrfs_wait_block_group_reservations(block_group);
>> @@ -2632,6 +2639,12 @@ static int do_zone_finish(struct btrfs_block_grou=
p *block_group, bool fully_writ
>>                         return 0;
>>                 }
>>
>> +               if (test_bit(BLOCK_GROUP_FLAG_ZONE_FINISHING,
>> +                            &block_group->runtime_flags)) {
>> +                       spin_unlock(&block_group->lock);
>> +                       goto wait_finish;
>> +               }
>> +
>>                 if (block_group->reserved ||
>>                     test_bit(BLOCK_GROUP_FLAG_ZONED_DATA_RELOC,
>>                              &block_group->runtime_flags)) {
>> @@ -2641,7 +2654,7 @@ static int do_zone_finish(struct btrfs_block_group=
 *block_group, bool fully_writ
>>                 }
>>         }
>>
>> -       clear_bit(BLOCK_GROUP_FLAG_ZONE_IS_ACTIVE, &block_group->runtime=
_flags);
>> +       set_bit(BLOCK_GROUP_FLAG_ZONE_FINISHING, &block_group->runtime_f=
lags);
>>         /*
>>          * If the block group is allocated up to the zone capacity,
>>          * everything is written and the zones should be full already. A
>> @@ -2700,8 +2713,13 @@ static int do_zone_finish(struct btrfs_block_grou=
p *block_group, bool fully_writ
>>                 btrfs_dec_block_group_ro(block_group);
>>
>>         spin_lock(&fs_info->zone_active_bgs_lock);
>> +       spin_lock(&block_group->lock);
>> +       clear_bit(BLOCK_GROUP_FLAG_ZONE_IS_ACTIVE, &block_group->runtime=
_flags);
>>         ASSERT(!list_empty(&block_group->active_bg_list));
>>         list_del_init(&block_group->active_bg_list);
>> +       clear_and_wake_up_bit(BLOCK_GROUP_FLAG_ZONE_FINISHING,
>> +                             &block_group->runtime_flags);
>> +       spin_unlock(&block_group->lock);
>>         spin_unlock(&fs_info->zone_active_bgs_lock);
>>
>>         /* For active_bg_list */
>> @@ -2710,6 +2728,15 @@ static int do_zone_finish(struct btrfs_block_grou=
p *block_group, bool fully_writ
>>         clear_and_wake_up_bit(BTRFS_FS_NEED_ZONE_FINISH, &fs_info->flags=
);
>>
>>         return ret;
>> +
>> +wait_finish:
>> +       wait_on_bit_io(&block_group->runtime_flags,
>> +                      BLOCK_GROUP_FLAG_ZONE_FINISHING,
>> +                      TASK_UNINTERRUPTIBLE);
>> +       if (bg_ro)
>> +               btrfs_dec_block_group_ro(block_group);
>> +
>> +       return 0;
>>  }
>>
>>  int btrfs_zone_finish(struct btrfs_block_group *block_group)
