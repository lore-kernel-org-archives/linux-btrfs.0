Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796862453;
	b=AFvx84zh+AMH7CnQJQ2j4hRw6O+QpA/Ovgqs461pbwbGdVyO5ZGQxSG14OLfKioIud/W
	 Ml42oJi6NiCBXWnsZoKrG5Sp3JqidOaPkPO/zyNBkANJF56y25iZBy1wGYC4zrq4WQpkr
	 X4fN/im2JhJV55DGibUVtC3fD7NNkoSgginmi6ro2etZIsuJaPVNmGZS3QmQSwhhw0vqr
	 3RiN3jgfUooB8i5J9VfgQHHWtrPgp9ogZn4XEktFILpfit5Xhr/9V+Z+01ET9tjhCyorq
	 Kkxqref/K2p9OaGju4D+cduXNZjohTzfcnmmuawiih6asOfOCxnNOeaHygAzv5N7suw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796862453;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=0bwekbWNRnKGBTxoIm3Av8Wl8NsBXhXf8ZQo2Lp/hF8=;
	b=AmYTK6gi8EqjJ0KGLEaoQPcJIppixH/Ud9xBuQVY7oT5XQsCMz9dX/S+P6IZ9dp/DuoV
	 Lp4nO4Iqgznje5JpOzz90JbUb/I0wywPEmwArQT7G4jhUxDHEMJ8SaJOtQVfV+vJ4umWx
	 NaXcQVAX14KGDbRnbVi7zHH0kCD0vmTNhRphjQ4gEqOS826QAgOzBStJr3ZWQxAdqRUJg
	 H30LgvMKIvLrU7xZ9f/QP7ou9rA3RTZ81analhd0uVoY7S6WwUA0fspfYmrR6whfNp4KW
	 A8a9wktEooyaQjLXHHlJI3wCoH4eGeqJzi3VnWPJpFfFaW7lr4lZKmGSlTfAxT0gyaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=tlAxJGqA;
	arc=none smtp.remote-ip=209.85.128.180
Received: from mail-yw1-f180.google.com (mail-yw1-f180.google.com [209.85.128.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4E90606A31D
	for <linux-btrfs@vger.kernel.org>; Thu, 10 Dec 2026 00:27:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4E90606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=tlAxJGqA
Received: by mail-yw1-f180.google.com with SMTP id 00721157ae682-8b2d14968c9so11964367b3.0
        for <linux-btrfs@vger.kernel.org>; Wed, 09 Dec 2026 16:27:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796862452; x=1797467252; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0bwekbWNRnKGBTxoIm3Av8Wl8NsBXhXf8ZQo2Lp/hF8=;
        b=tlAxJGqAjlPKqN9dAvCiANFiqjXWDAf5Vw1meqaJZz2kcsD7YaphQdUkzwrs7Dahir
         dxAI/1KNiWE5y6o4R2kUeo4Kwan5cDv+vozcfuybPdmmlUkT+S5RsXn5QfATSdNwR7DX
         TRPmB91DTmsrcNPNVJ2oY2KzpyNvxlRqghP4c=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796862452; x=1797467252;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0bwekbWNRnKGBTxoIm3Av8Wl8NsBXhXf8ZQo2Lp/hF8=;
        b=fYjsQltfGZfZMFV/14WJSw9Tn4I3IIcK9IXWfrkPRB242YSMJNl58ICJiQ7oQfgrPj
         JVJnYQCTBWwP4Wq0a4VfMYs5hZpPdiVVcwatcqPauFyOf/YE+3N2ZQ7sBg/oPScubxOp
         dUSXXPuhiXBkF7m71ilefMfY6T0788slZpRexGeXixI6BpYHq4encNflf2JGmwIy5hpW
         BXKXcix+XIWq5jGZVu5YXqj4//2fZw/wmsIejJYKH7PYLX2ugvpynacJzEDTyKuiL+r+
         u9e+2UJOMxYys8waSwsgvjSfzmlRvs0gm+wQhzMp8G+h1Z9nR9SkYcDaODftMi+IJbTU
         J99Q==
X-Forwarded-Encrypted: i=1; AL+hErHiYTqXdCFyDgo1OFtrrrZjnnRuHRTEcXAXcVjZscXQqB0QsZVf/CJ7OUpuG+vcF22t+B63NWtmy2kjgg==@vger.kernel.org
X-Gm-Message-State: APuU4Z+ioWqfLJMMYszkmOsc1T+wuuIEPieyDJ49iKc34XIGA9He+apB
	trTUHZ+7QIF5XY8QGSFGbb/z44/4zZYQbz2n8MBAUKQYxqOoWSFwRoxyleFL/zSOq7g=
X-Gm-Gg: AZFdTZcBhY19eVe2r5dXZ8Xs4vRagdvKPC6GDJ7nCyOjs7HU4bUMR9ECol2sYdJ2RB/
	WOsQfmsGDAgJXQbL6PQXkmrqfKv8/LL3+sPEEILYb5nG1CwgMhoeUEBEw5jWiPZtydfUmngtPTi
	AKEQFPjJ7MijmwUZINYxBbUPZSxxTQOdzdNWDEkmVI/yiShCS1Ug8E87xYk3OUF6kaK94crSWxj
	4x1EF1JZ33e01W9vXiWVHTC9YkV/bExoVGXHu37uK0KIyVxBjwnfaIKyOFxRSWmBNI9TSjve8Yo
	TiZICI4tIlCuEooQykepBFVeWQQhmtarYkC2jOLstw+itw0+pqjZJpAkNN0BblrrFpUU6J/+cj5
	Ee0iSzmngxjWn2tBKdN1POveLJIS6AmJJniPNgrzKfG7mzDIVQUdObxfIy+EdCnIFdQgwPk/etq
	1PBXMZa1HlcoUhS0mfxE9819tCO2eXx+BkovS9vUtWZ4QerJoNjp/07ajSYi5F2GdmCww+rnnzr
	CIZSADw/AGFs37nyFZiC1NF3WuCBojj763D0/VvK6DacsRkbKSz3LEYRdxm8pG7X+iK8W/ie0Eb
	QF3vvpnOluT2uI2xRq2TdkNfw1XpizdfOrwxCn89bNxC2tc8Dm/96xEWS72bwszgRceE9JD8hHa
	Wqs2socCT3AAD9xywBZeg2WoZ/s1CQFk1oDtHKHLXK3Gd/9rWTuiFlLXQ/ARg6u1kFhpaZFR4AB
	9JwIT7cIA8iv3qp4KS+fVuQYb8v7RUkLheU/s64EdmtflxODPDzAk9N1KFwv5wm2DDLR6G601fi
	8L9a6qEjKdMDthU1RY=
X-Received: by 2002:a05:690c:a6d3:20b0:8b3:5f18:7f81 with SMTP id 00721157ae682-8b735b473f4mr9534577b3.65.1796862451763;
        Wed, 09 Dec 2026 16:27:31 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7366ced56sm17134197b3.34.2026.12.09.16.27.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 16:27:31 -0800 (PST)
Date: Wed, 09 Dec 2026 19:27:29 -0500
From: Chris Down <chris@chrisdown.name>
To: Filipe Manana <fdmanana@kernel.org>
Cc: David Sterba <dsterba@suse.com>, Chris Mason <mason@kernel.org>,
 linux-btrfs@vger.kernel.org, linux-kernel@vger.kernel.org,
 Filipe Manana <fdmanana@suse.com>, kernel-team@meta.com
Subject: Re: [PATCH 0/2] btrfs: Fix a couple of fsync bugs in directory
 logging
In-Reply-To: <CAL3q7H7Umb69NKMVKqSENDjVb2SSD1O1-Tc2PKp_b8vOoaV32A@mail.gmail.com>
References: <cover.1796839761.git.chris@chrisdown.name>
 <CAL3q7H7Umb69NKMVKqSENDjVb2SSD1O1-Tc2PKp_b8vOoaV32A@mail.gmail.com>
Message-ID: <axnx8QjPqlsRsUT0@chrisdown.name>
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

Hi Filipe,

Filipe Manana writes:
>I haven't looked at this yet, but Sashiko found some (potential) issues:
>
>https://sashiko.dev/#/patchset/cover.1796839761.git.chris%40chrisdown.name

Oh thank you! I kind of forgot Sashiko doesn't post directly on some lists.

I am a rank beginner in the btrfs code, so please read the below as my not
very educated thoughts on how things look to me right now, and please tell
me if you find that I've got it quite backwards :-)

1. btrfs_del_items() failing in btrfs_batch_delete_items()

Hmm, this looks like Sashiko is correct. As far as I can see
btrfs_del_items() takes the items out of the leaf before anything in it can
fail, thus the async flush ignores the error and the hole is never
recorded. Recording the hole before looking at the return value should fix
that and I can do that for v2.

2. The trailing gap in log_dir_index_holes()

Ah, this is my bad. I had thought the last range log_dir_items() logs
always covers the tail, but it actually starts after the last key that
existed at that point...

Logging [prev + 1, last] when the walk runs out of index keys should work I
think? I think that range can't cover a live entry, because indexes are not
reused and insertions are flushed lowest index first, but I'd be grateful
for some extra eyeballs on that.

3. Distant holes in btrfs_batch_delete_items()

This also looks valid. I wonder if it would be better not to record
anything. For example, I wonder if we could COW the leaf with the
directory's next index key, so that log_dir_items() finds a changed leaf
next to the hole and logs the range by itself instead. A quick hack of that
passes all my tests, including the two cases above, but I don't know
whether dirtying another leaf from the delayed item flush is acceptable,
eg. for the metadata reservation. What do you think?

4. The overlap check in log_delayed_deletions_full()

Also looks valid, I'll check against the first and last index it copies
instead.

>Also, do you have test cases for fstests? That would speedup my review
>(probably tomorrow).

Not yet, sorry, only some hacks and scripts using dm-flakey. I'll send
fstests cases along with v2 which hopefully I should have up either tonight
or tomorrow, so there's no need to go through this version in too much
detail.

Thanks for taking a look!

Chris
