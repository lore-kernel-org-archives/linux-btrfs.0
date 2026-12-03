Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.58
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796293285;
	b=dbVG44mty2NE1PwWq41xdIge69fe0bC5Yo7dIuyLcZSKgsyHKvyUXaweIaj9r53STq2M
	 94uqW1RW0gPV62wmaVzYFCN5e3dCe+OHA+mK7fzr7qsMgMYkBDgZPXCGAAu758an3aVkA
	 GqOTp1NU1T3f3lEPlaU0JjvT3i4XgFMmJA81XAnhzgMEWIcb0s4oxHasgh+HEu+76FacN
	 6dGsgY5ewQfpRzpX7MmMmJsTlriL5UkKlbvmBlYa1KJMpIe2DdiDoOZkKL147T1Souvo+
	 fUBGkg8Z00B8p2lQmhgLOEmucqr2GpivuJ/cphC9eteY+RR7C2wTwwyUIe2WSZcHsNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796293285;
	h=DMARC-Filter:DKIM-Signature:From:Date:Mime-Version:Content-Type:Cc:
	 Subject:In-Reply-To:X-Lms-Return-Path:X-Original-From:To:Message-Id:
	 References:User-Agent:Received:Content-Transfer-Encoding;
	bh=lJr2Zm6wR0B71gzLWuaPZzEyOd7XnDMVlTzZKwI3iAg=;
	b=jo91YdpGnyyT93fbz+FRrvOqpUNvhIdfWyhYalJ0HFl6opksVgM1STuuDOazqgNDrvv2
	 TpWMyYH/TBH/0D2A58IrTS/W1t1K7ob0LP3UXSTbHhu/blnsWqnfDU80m8ikZUnraMUKE
	 GErz8jTyoVD9A5jIR+QZphZbaliiFDr3JypJOt8WnonW3rhUTsEXVHimFp1IyMlhw9QwH
	 Kywg+d7uq6+n/DCRsuRKlHzrN6YGXJ1RTWVXlfPkudD7RsNQBuXQoum7MXR46CTFOoQO0
	 Vs0Yxeb1JcDw3msHa+DulXydo3/PJo/NIqNZq824flogR9sokWgicnqEQFqjK8Y4cAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fygo.io;
	spf=pass smtp.mailfrom=fygo.io;
	dkim=pass header.d=fygo-io.20200929.dkim.larksuite.com header.i=@fygo-io.20200929.dkim.larksuite.com header.a=rsa-sha256 header.s=s1 header.b=KsaAgTdv;
	arc=none smtp.remote-ip=209.127.231.58
Received: from va-2-58.ptr.blmpb.com (va-2-58.ptr.blmpb.com [209.127.231.58])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57D1F606A32C
	for <linux-btrfs@vger.kernel.org>; Thu,  3 Dec 2026 10:21:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57D1F606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fygo.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fygo.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fygo-io.20200929.dkim.larksuite.com header.i=@fygo-io.20200929.dkim.larksuite.com header.a=rsa-sha256 header.s=s1 header.b=KsaAgTdv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=s1; d=fygo-io.20200929.dkim.larksuite.com; t=1796293278;
  h=from:subject:mime-version:from:date:message-id:subject:to:cc:
 reply-to:content-type:mime-version:in-reply-to:message-id;
 bh=lJr2Zm6wR0B71gzLWuaPZzEyOd7XnDMVlTzZKwI3iAg=;
 b=KsaAgTdvpuXdiL7lK8sxvx8YsTE6tus/VTI0JBiYWxYOTuZQQIpoxM0zFF07LWp7cj5clA
 VmJypED6m/mhYcVvylNOOWNxuMBrZhWagv20NRonzOBw4I9367MR7+hswyxgRTUhUyu6T4
 jQFfk3ENUXwR8fCybJUFBfXBsneMwuXNaItU36mPbJJ4E8g09PAgzHYLSLVUmizQFkl8PH
 W3Bmm7jGbBv9T+UZgW97p2vysIplp3hAkFr8qsfUaYJl/98RYdKyibIypq9nYvJNIHiMeR
 G2bzUFydF/wWAssyXYSK1c7mwPx8E7S6jP0+qenKyjFHbLC4YpgNlvsqXCgq2A==
From: "Dongjiang Zhu" <zhudongjiang@fygo.io>
Date: Thu, 3 Dec 2026 18:21:09 +0800
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Cc: <naohiro.aota@wdc.com>, <a2jphilipp@gmail.com>
Subject: Re: [PATCH v4 2/4] btrfs: zoned: recover active non-data block group roles on mount
In-Reply-To: <cdc7a953-58a6-4fb5-9dbf-f29f39d542cd@wdc.com>
X-Lms-Return-Path: <lba+26b11429d+624a01+vger.kernel.org+zhudongjiang@fygo.io>
X-Original-From: Dongjiang Zhu <zhudongjiang@fygo.io>
To: "Johannes Thumshirn" <johannes.thumshirn@wdc.com>, 
	<linux-btrfs@vger.kernel.org>
Message-Id: <73ac5a78-d678-4c94-b449-b55fa8d9f7ce@fygo.io>
References: <cover.1795600611.git.zhudongjiang@fygo.io> <c543a0d6c901fa781c6ab2db4db102691183275d.1795600611.git.zhudongjiang@fygo.io> <c8bf89d9-a93a-481b-a260-b9f4c61a016a@wdc.com> <c73e5adc-5fe5-4cfa-8195-f3e96a5e7ace@fygo.io> <cdc7a953-58a6-4fb5-9dbf-f29f39d542cd@wdc.com>
User-Agent: Mozilla Thunderbird
Received: from [192.168.8.64] ([183.34.113.199]) by smtp.larksuite.com with ESMTPS; Thu, 03 Dec 2026 10:21:16 +0000
Content-Transfer-Encoding: quoted-printable

=E5=9C=A8 2026/12/2 19:25, Johannes Thumshirn =E5=86=99=E9=81=93:
> On 02.12.26 11:16, Dongjiang Zhu wrote:
>>>
>>> Sorry for hopping in again, but can this be reached with a read only mo=
unt?
>>
>> Hi Johannes,
>>
>> Many thanks for taking the time to review this. Yes, this path
>> is also reached on a read-only mount, so the unconditional zone
>> finishing is a problem.
>=20
> Thanks for confirming it.
>>
>> Your recent work overlaps with patch 1, and I also saw your work
>> on offline recovery for extra active zones. If you're interested,
>> please feel free to address the issue described in patch 2 as
>> part of your work. I'd really appreciate it. Also, many thanks
>> for all your recent work on zoned support.
>>
>> Would it make sense to submit patches 3 and 4 separately for now?
>> They address independent issues.
> I think a v5 of the series will be sufficient. I'll review as soon as it =
is out.

Hi Johannes,

Sorry for the change of plan. I've sent v5 with only patches 3
and 4 from v4, as they address independent issues.

I've deferred v4 patches 1 and 2 for now. Patch 1 overlaps with
your work, and Sashiko's review raised some challenging issues
with patch 2 that require rethinking its design.

Thanks for your review and patience.

Dongjiang
