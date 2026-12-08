Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796694941;
	b=3MxLnXw1wUhK8/2mmD48FbW39Ts39LCXI5vuFXa2H19MbJ628Vr02GRZ28yVX2pm2GcG
	 ctDoBE2CKKxOLC0FxbIT/tA5ieTAMLnpfkr9orWqEjJxOFOyDfxaN9j1wVPV/NlBAkZKM
	 crU9SldDxw6p+2jSkB/9kNaWDQhJkJh7fyc96+KqfjlL2/VJIPqmgomYpAWZXKmBfl2gY
	 CbcrNC83UByo97MTTc2qCxH1i+aCOlrFUmw8cFblfJighucVsJi6zyADsjlGMhORN1S0O
	 BjXpWEWH63JOI+Jy1EYQcOOe9opzuxTFIWiFDPCwHHThe3krry7xhYI8PlxSP6VbcNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796694941;
	h=DMARC-Filter:DKIM-Signature:Message-Id:In-Reply-To:
	 Content-Transfer-Encoding:Cc:From:Subject:Date:X-Original-From:
	 References:User-Agent:To:Mime-Version:X-Lms-Return-Path:Received:
	 Content-Type;
	bh=2tLHZtuOfMTLUqMGGhWcHIcxLPRqtw34RjFVLazqFBs=;
	b=UVh+Fc+oerQp1JMuQnZTU1QyqdvJckVkrGtH45Lbks+3bh3v0ZegU2hMbQd3E4n66VDG
	 qLLxzzemn59yHMbqkw/ll+FwO1UBVCsa/DmE6gwGNOBEEpxb/yEZJzHyuCHGRpN31u43X
	 SI25cdcONqwad31SsrIZHU6N7L3IZ/CrNXeBKB3j+pQJ6CTZ0xR8B5/QpzTBSm21BvUlY
	 TMAj0QLwHtH2D4+weHsqabrk5zpOGRLOTWO6XUPYUaqsDqWMB4EMs0KgMxxFihCFQJuhS
	 91XjqExevicKavlihkoFQJI2Tld3hideomASLwu2AM8KsT8lJmgvXBDd+6Hfrfvz3/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fygo.io;
	spf=pass smtp.mailfrom=fygo.io;
	dkim=pass header.d=fygo-io.20200929.dkim.larksuite.com header.i=@fygo-io.20200929.dkim.larksuite.com header.a=rsa-sha256 header.s=s1 header.b=osiyeJCg;
	arc=none smtp.remote-ip=209.127.231.19
Received: from va-2-19.ptr.blmpb.com (va-2-19.ptr.blmpb.com [209.127.231.19])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7524606A31D
	for <linux-btrfs@vger.kernel.org>; Tue,  8 Dec 2026 01:55:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7524606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fygo.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fygo.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fygo-io.20200929.dkim.larksuite.com header.i=@fygo-io.20200929.dkim.larksuite.com header.a=rsa-sha256 header.s=s1 header.b=osiyeJCg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=s1; d=fygo-io.20200929.dkim.larksuite.com; t=1796694933;
  h=from:subject:mime-version:from:date:message-id:subject:to:cc:
 reply-to:content-type:mime-version:in-reply-to:message-id;
 bh=2tLHZtuOfMTLUqMGGhWcHIcxLPRqtw34RjFVLazqFBs=;
 b=osiyeJCgFNDfmNV+vl/N4VgIBS0TFWMMmjxbSpGy59YOBI+c+CC035zQl75H9UIZaq7XLq
 DeFmu+V4KlQAtc2Rp6yFELMR2csn3GHVbjrq+UFOlymSuaB70ph2RfSZxEcQzW+x2WeTve
 92mnum8djhTnL+KOty5iayJkdXJvj4958WFoQgazpL60s3GfsSpfN9W9vdrRAotZWAiWLC
 ktIjCLlgTQta+J12zNJpjzbdH3X3NitIQsYN7/RqTgZGKU5KCS4zWQBKRFK+J+cjaEpaJh
 8hpISJ8/UKgvsNi4fyTIZ2NBLooyA0BcntrC9/6ewSUaAr9HfMsc46kprI+XbA==
Message-Id: <b478d5b5-7bb7-4dcf-b2b1-b6d24c034d3c@fygo.io>
In-Reply-To: <94a68c00-49c0-4ba1-82a9-bd49dc99c608@wdc.com>
Content-Transfer-Encoding: quoted-printable
Cc: <naohiro.aota@wdc.com>, <a2jphilipp@gmail.com>
From: "Dongjiang Zhu" <zhudongjiang@fygo.io>
Subject: Re: [PATCH v5 0/2] btrfs: zoned: fix activation deadlock and zone finishing race
Date: Tue, 8 Dec 2026 09:55:26 +0800
X-Original-From: Dongjiang Zhu <zhudongjiang@fygo.io>
References: <cover.1796287795.git.zhudongjiang@fygo.io> <94a68c00-49c0-4ba1-82a9-bd49dc99c608@wdc.com>
User-Agent: Mozilla Thunderbird
To: "Johannes Thumshirn" <johannes.thumshirn@wdc.com>, 
	<linux-btrfs@vger.kernel.org>
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Lms-Return-Path: <lba+26b176394+557bc0+vger.kernel.org+zhudongjiang@fygo.io>
Received: from [192.168.8.64] ([183.34.163.236]) by smtp.larksuite.com with ESMTPS; Tue, 08 Dec 2026 01:55:31 +0000
Content-Type: text/plain; charset=UTF-8

=E5=9C=A8 2026/12/7 20:33, Johannes Thumshirn =E5=86=99=E9=81=93:
> On 03.12.26 11:18, Dongjiang Zhu wrote:
>> This series fixes a self-deadlock in allocation-time activation of
>> non-data block groups and a race between concurrent attempts to
>> finish the same block group.
>>
>> It contains patches 3 and 4 from v4. Patch 2 needs further design
>> work, and patch 1 overlaps with Johannes's work, so those two
>> patches are deferred.
>>
>> Changes in v5:
>> - Split out patches 3 and 4 from v4.
>> - Add a Fixes tag to the activation-helper removal patch.
>>
>> v4: https://lore.kernel.org/linux-btrfs/cover.1795600611.git.zhudongjian=
g@fygo.io/
>>
>> Dongjiang Zhu (2):
>> =C2=A0=C2=A0 btrfs: zoned: remove obsolete non-data block group activati=
on helper
>> =C2=A0=C2=A0 btrfs: zoned: serialize zone finishing per block group
>>
>> =C2=A0 fs/btrfs/block-group.c | 38 ++++++--------------
>> =C2=A0 fs/btrfs/block-group.h |=C2=A0 1 +
>> =C2=A0 fs/btrfs/zoned.c=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 | 79 +++++++=
++++++++---------------------------
>> =C2=A0 fs/btrfs/zoned.h=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 |=C2=A0 8 --=
---
>> =C2=A0 4 files changed, 39 insertions(+), 87 deletions(-)
>>
>=20
> I've applied it to for-next, but with ab38d20c6839 ("btrfs: arm periodic =
reclaim on bytes freed, not net bytes freed") 2/2 had a small conflict I re=
solved. Please double-check!

Hi Johannes,

The conflict resolution looks good. Many thanks for your review!

Thanks,
Dongjiang
