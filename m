Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796211985;
	b=Hfw84nV7MTuZpWJQYb7VQtwfAWofPMJ+y1nOEeqBWgBgBAA68SO50ODUvOu1M7vMOzFV
	 QlDrMyJUm/BrHntH46lS7gqYpdsK1ZhqvxUEU98ROtuR/yke9lsjCnpsMYo3MrCGhT36h
	 QPFkwYDQPAVGoYzXY+UX31Ek9CTOQy9iiV8yEk5tryrCsnyblYX4kkkuQoxGlbLhilZZm
	 e4AZN7ZJ+DdkzsUGQcXF93Ifl9y9CLDeQKqaMGACjfSsjwdUEOBDQqRTKpDCboXtS3wjf
	 kK8uaigZdbJnb8hKdz4gCEBWpQOBhaZSzlkhb5ZhhIXsW/Bysi8Uhx23Fw88sTP816Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796211985;
	h=DMARC-Filter:DKIM-Signature:Content-Type:User-Agent:From:Subject:
	 Received:To:Content-Transfer-Encoding:In-Reply-To:References:
	 X-Original-From:X-Lms-Return-Path:Message-Id:Date:Mime-Version:Cc;
	bh=zByIjByrB9PRE5VxlBLkXzG2621hBEaqCIUA1OxDmlA=;
	b=hHDt28gBy5+A4q2OWOghTMSLs+AFFWCxdu3y1EWVPLS85v9PnJGWtPDJ/Nr/+JW/yykC
	 psnIub8yY/broFDP0CfaGPJfeLMYxZiCEci9g5gIvKXpW9loPOZL7N7OfUJ0Qf4mdAUkf
	 zHxx8fqBvCMQuwasXyiOWKvzstWcn/AMe2+hascyI6vowYNULcCsA80DwqPEugDygvfrV
	 v1YVjilJD+6cZdJMp+AYqJkOSoDFywZUI55puBJnCXymlzuvzyaudAsMVwB14E0lOazhe
	 BA9lswV3lAmtUSIH2U56h/eNswo5Kse+OkiKBsNCONxrdkef/RXw4OZuBqgsSnq9CRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fygo.io;
	spf=pass smtp.mailfrom=fygo.io;
	dkim=pass header.d=fygo-io.20200929.dkim.larksuite.com header.i=@fygo-io.20200929.dkim.larksuite.com header.a=rsa-sha256 header.s=s1 header.b=TxS++O2G;
	arc=none smtp.remote-ip=209.127.231.56
Received: from va-2-56.ptr.blmpb.com (va-2-56.ptr.blmpb.com [209.127.231.56])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC315606A31A
	for <linux-btrfs@vger.kernel.org>; Wed,  2 Dec 2026 11:46:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC315606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fygo.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fygo.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fygo-io.20200929.dkim.larksuite.com header.i=@fygo-io.20200929.dkim.larksuite.com header.a=rsa-sha256 header.s=s1 header.b=TxS++O2G
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=s1; d=fygo-io.20200929.dkim.larksuite.com; t=1796211974;
  h=from:subject:mime-version:from:date:message-id:subject:to:cc:
 reply-to:content-type:mime-version:in-reply-to:message-id;
 bh=zByIjByrB9PRE5VxlBLkXzG2621hBEaqCIUA1OxDmlA=;
 b=TxS++O2G1M+lYjMBbedfc9yRwfx/Sm4O/8et5SwWtRDfCvSP6P0KWjBcQw9lLCJBRdDj9L
 6DyBzohbiSGq0mFldpUBBFNx5ZHcoTR6pAMo6bTBGG4M38gcOWrF1FoEk+8FNZCg2+KB1e
 C8VSxfKJxLGNmgCRv2QBvw2vyqg6gbWT9nF9K9xFnX+/SSLN25BLBnRQ6/LrZf6sSoZIH/
 ORVU5TW4HEEvsbwK3m+9TS2x8gvqIs8VPgvPSekU35Vw3pyWyyfVejBYf2bCfa/IcgQ/eQ
 i1HSK+SAywue5KS0//ceEwgTW8V40CgOEb+jAsYYJjryF4iypXBS/Pm+pWbB7g==
Content-Type: text/plain; charset=UTF-8
User-Agent: Mozilla Thunderbird
From: "Dongjiang Zhu" <zhudongjiang@fygo.io>
Subject: Re: [PATCH v4 4/4] btrfs: zoned: serialize zone finishing per block group
Received: from [192.168.8.64] ([183.34.171.249]) by smtp.larksuite.com with ESMTPS; Wed, 02 Dec 2026 11:46:13 +0000
To: "Johannes Thumshirn" <johannes.thumshirn@wdc.com>, 
	<linux-btrfs@vger.kernel.org>
Content-Transfer-Encoding: quoted-printable
In-Reply-To: <bf71dd1e-1d50-4ca7-ac2a-0bb240db8a5d@wdc.com>
References: <cover.1795600611.git.zhudongjiang@fygo.io> <d570243c5583a97474731adb2a2035fe647abb57.1795600611.git.zhudongjiang@fygo.io> <bf71dd1e-1d50-4ca7-ac2a-0bb240db8a5d@wdc.com>
X-Original-From: Dongjiang Zhu <zhudongjiang@fygo.io>
X-Lms-Return-Path: <lba+26b100505+51e949+vger.kernel.org+zhudongjiang@fygo.io>
Message-Id: <77e67de9-f67b-45cd-9ca8-7bf69dce7a0d@fygo.io>
Date: Wed, 2 Dec 2026 19:46:07 +0800
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Cc: <naohiro.aota@wdc.com>, <a2jphilipp@gmail.com>

=E5=9C=A8 2026/12/2 19:26, Johannes Thumshirn =E5=86=99=E9=81=93:
> On 25.11.26 11:21, Dongjiang Zhu wrote:
>> On an HC620 with max_active_zones=3D128, buffered writes occupied all 12=
8
>> active-zone slots. A metadata-heavy create/delete workload followed by
>> sync then forced a metadata block group switch.
>>
>> A kernel with additional zone finish tracing reported:
>>
>> =C2=A0=C2=A0 zoned-debug: finish clear-runtime bg=3D140928614400 caller=
=3Dbtrfs_zone_finish_endio_workfn comm=3Dkworker/u8:7
>> =C2=A0=C2=A0 zoned-debug: finish early-inactive bg=3D140928614400 caller=
=3Dbtrfs_check_meta_write_pointer comm=3Dsync
>> =C2=A0=C2=A0 zoned-debug: pivot finish ret=3D0 old_bg=3D140928614400 new=
_bg=3D339839287296
>> =C2=A0=C2=A0 zoned-debug: activate fail slot bg=3D339839287296 type=3Dme=
tadata left=3D0 max_active=3D128 comm=3Dsync
>> =C2=A0=C2=A0 zoned-debug: finish zone-mgmt bg=3D140928614400 ret=3D0 lef=
t=3D0 caller=3Dbtrfs_zone_finish_endio_workfn comm=3Dkworker/u8:7
>> =C2=A0=C2=A0 BTRFS error (device sdb): error while writing out transacti=
on: -EAGAIN
>> =C2=A0=C2=A0 BTRFS error (device sdb state A): Transaction 67 aborted (-=
EAGAIN)
>> =C2=A0=C2=A0 BTRFS info (device sdb state EA): forced readonly
>> =C2=A0=C2=A0 zoned-debug: clear-active dev=3D/dev/sdb pos=3D140928614400=
 left=3D1 max_active=3D128
>>
>> The transaction was aborted before the old block group returned its
>> active-zone slot, forcing the filesystem read-only.
>>
>> This happens because do_zone_finish() clears
>> BLOCK_GROUP_FLAG_ZONE_IS_ACTIVE before issuing the zone finish operation=
.
>> This allows the following interleaving:
>>
>> =C2=A0=C2=A0 Thread A, endio worker=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 Thread B, transaction writeback
>>
>> =C2=A0=C2=A0 clear ZONE_IS_ACTIVE
>> =C2=A0=C2=A0 call_zone_finish(old)
>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0 observe old as inactive
>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0 return from do_zone_finish(old)
>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0 activate(new)
>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0 fail with left =3D=3D 0
>> =C2=A0=C2=A0 clear the device active bit
>> =C2=A0=C2=A0 increment active_zones_left
>>
>> Thread B treats the cleared active bit as a completed finish, although
>> thread A has not yet returned the active-zone slot.
>>
>> Add ZONE_FINISHING to serialize finishers per block group. Keep
>> ZONE_IS_ACTIVE set until the device operations and active-list cleanup
>> are complete, then wake waiting finishers. Release any temporary
>> read-only reference acquired by a waiting caller.
>>
>> Assisted-by: LLM
>> Tested-by: Jochen Philipp <a2jphilipp@gmail.com>
>> Signed-off-by: Dongjiang Zhu <zhudongjiang@fygo.io>
> This is partially already covered in for-next with: "btrfs: zoned: don't =
wait for a zone finish after a filesystem error".

Hi Johannes,

Thanks for pointing this out. I think these address different issues:
your fix wakes waiters after a filesystem error, while patch 4
addresses a race that can cause the error in the first place.

Am I missing something?

Thanks,
Dongjiang
