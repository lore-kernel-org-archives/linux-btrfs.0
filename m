Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798100724;
	b=QIrgSw6yQEu95PSnlpMVUlrlUJ0JLsGXRLG6I7B9BF7juP1Pl9C7WP7a+C7ssn948wEs
	 I1bhAmAMMJO2us4YkR0IBT/MhS9zR4ohb0b3WtXppj7z4Rrbk6dQgwOyyi3Sj/VPVtjsU
	 hriGp43B6u+sQSyi+9dKzi4rswgWL2G7LaVsguIcBwIHfDYNlczZvpUPCQB7uUIFG+QLn
	 howdOhaGJf1nKJvVEfH0x1mR6L6/A0eBoCgI5VFCbXTvn0BvOWPmFfPdQ0Y4EHrh6ni9g
	 lLKs6twLtnSyhc6PQKgvqUPm2zyCjR6RFp5f3CgaHdi7AtVoEH3AqzYwY1JHivdIkNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798100724;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=4lIPe8iBM2Ht5mOpqmFZ9TD65qdJ2Xgat4qTr1gjWGw=;
	b=CBGLo3vo4up982AGsLPJ9U0lJXRjcmd7or1tIxe8t9HCBKGGGtkvuYPjRm4drIcxj37F
	 875Q7ZkLojrfmbTQ20AWmAP3qQzT0HINVd6OItMvhu00I5ylTfpbjrn523/inLiwrO8c8
	 rlbvhPwRSJcys0znOuDIdDU42S1nZ7s9VwVLCM9s717yIAeQFdzkGpILkAe2bOMcTdM4p
	 Cu+/Q/TqzbD2jx5gQZrSl421SnDVHM0+oTTFhGJ3ff7f8r5qEBejqLA4nj9YJ/Agl1j3h
	 oHBEve88Yy9l8PV1TgSZPdeuCR8ul9ZJgHzsV1mYdnT6VEgBifimIRYvpjEPcRI16OQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Mxfnyla0;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93E9F606A31A
	for <linux-btrfs@vger.kernel.org>; Thu, 24 Dec 2026 08:25:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93E9F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Mxfnyla0
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bdb779be7fso19632945e9.1
        for <linux-btrfs@vger.kernel.org>; Thu, 24 Dec 2026 00:25:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798100722; x=1798705522; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4lIPe8iBM2Ht5mOpqmFZ9TD65qdJ2Xgat4qTr1gjWGw=;
        b=Mxfnyla032OF0SOg0LsC6hKLVLe+gayo8i5z1o13OFsBDPe3stKGQll59gBK9k/ZSi
         v/dSxjsSBmmD3yrWbIEnJIm2afwGtcataMb9GFUM4MezN1El/9lrulJy88rne/+f84vW
         C/Hb5pOwH6rLlJM9LgCul7Pkdw6KZI8jPF5z8uc+KZjjaWRBARtrueYGLt1jArW1mfez
         nTaApmVp4Cvv4vjL4W8hhQNyiA3aNsH74K/BNnj9FEdd+39Tr6GS07DxasqQHVAwrvI1
         /wusk2K8PbAkeQd0hDQ/asPiCR3eresQoiC0dwhv1JdTs68vozjATjQiz8kCavPlVDpX
         YWoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798100722; x=1798705522;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4lIPe8iBM2Ht5mOpqmFZ9TD65qdJ2Xgat4qTr1gjWGw=;
        b=TnuxA4geiRam56xixdF65KQIkEiWqUB71AVOLqiHDV4EAY3hbdPCYA/rzRIClgQydG
         dfYFUBOESyZH0Yq+QyoR2pMtShRXyVNcMbs8eJRVlMmyBNeYdMeuV+KcaN7b+jfmekLi
         yjJ5W4aQgKbYy5RP2dLhnQyAkMMEJJNBMOCLuVdt8E3KgndZAQkEeHzBAUUF3Jgbq4q/
         a0/7uVDk8j+17plon4suNa0otu17MIBBtn1T8wEw1G+WNbngw0lwUBz54J7z/LzzMjoN
         rL5xcEGuolF+CIR8k6gaj3p6v11IIwWdz2aJd7JjIsWHvMXrvMBczSvHYbxlzfh3NTYc
         QOFw==
X-Gm-Message-State: AB4q+uHwsU0IeI7UHFDAB7w+ejS1qu/lQRPQJlhzieyQknedptTdH2re
	WGABtbXZtcK9sZmzHqjNZpUiN3nfOpzsQVMLVg4B9i7OEr5RrBPvup1v
X-Gm-Gg: AZFdTZeDq098cIh7M+snFpQzJJAk9vlJxgLUDaEJ+ZnGngGE/9OHtoozSNmLNMIqTcD
	OZ8eNfUPqfFLUveno4mC6WPWU/yMow+Q7H8q2aF5dGhNPS4rZGZrquKPZpsjNujp+lBbRgq2vHO
	rO1uWBwUXTHNCfwr9cSz13aFYntUQzz1qTIdCLRGhPweBqy5/qVVYpL7PNcL6LDImB7fnISyvbf
	dyYhpwAYi8QQSAuyxdp41G3qMmbAIvRib+14SpEDVqsb5ffIJWt+86M55nF5E3bp1eowK/iAfZz
	K1yX/etnZ7ylmyMhVeQicmVq9THuMYeKG1gttavb3UlfGVnlW4tySAAG4TVm968jPlsxc9DS6zm
	IESfmmtmdlibKGZoSxgXWSE6hKUaU43eH61sq59+crQ7hMy+Bl0OeCJhcrUCOvjh7CsWplHYUA8
	PHgpmshL6GRC+i5o/kcEJlgmqsKGrAoGeLh8j3v52rvW8JMgRuK8mUbl79KQJ2AucHBvj5yY8lw
	mcPpTrFdkwAZaoD76ArwUiNmlUo7uLNuV0enKSOSH5mz9H/KQ3x8BCceq9jO6DkaXuiQgLipoLQ
	P7gE4o1diGyKmy9sOioN3AQoQY8Dk3HYTl9PvsxoreIvGkOrJwRVY3sBAjgoNma4jyD5HXDwkNg
	yluZT0+biDtpPOu2oKbouBtGOrq7JCNqP7oMkI40ZGg==
X-Received: by 2002:a05:600c:524d:b0:4bd:83e3:2db4 with SMTP id 5b1f17b1804b1-4bdcf8cbf4bmr151670765e9.18.1798100721728;
        Thu, 24 Dec 2026 00:25:21 -0800 (PST)
Received: from Arbeitszimmer ([2001:9e8:db19:9600:ee97:63eb:5889:7703])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb104a20esm348266315e9.11.2026.12.24.00.25.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 00:25:21 -0800 (PST)
From: Christoph Berliner <caberliner@gmail.com>
To: Torstein Eide <torsteine+linux@gmail.com>
Cc: linux-btrfs@vger.kernel.org,
	Qu Wenruo <wqu@suse.com>,
	David Sterba <dsterba@suse.com>,
	Chris Mason <mason@kernel.org>
Subject: Re: [PATCH v2 1/4] btrfs: raid56: write all data sectors to the dev-replace target
Date: Thu, 24 Dec 2026 09:25:19 +0100
Message-ID: <20261224082519.400072-1-caberliner@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <d1c36e74-c13f-46cd-921a-3ab6c69d1064@gmail.com>
References: <d1c36e74-c13f-46cd-921a-3ab6c69d1064@gmail.com>
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Wed, 23 Dec 2026 16:44, Torstein Eide wrote:
> Ok, I will wait and include the fix from also
> https://sashiko.dev/#/patchset/20261223-btrfs-raid56-replace-parity-v2-0-d994f401eff9%40gmail.com

Please do not wait for a fix from me. I think patch 1 should stay as it
is, so please ignore my request not to merge it.

I tried to find the good copy by comparing source and target with P/Q.
That fixes the case I reported, but without a csum the RMW cannot know if
the source or P/Q is wrong. With stale P/Q and a canceled "replace -r", it
lost data that is fine on for-next.

In my tests, patch 1 is only worse than for-next if the source has wrong or
stale data without a csum. for-next can lose files without any earlier
error: in a raid5 test built for this, in 12 of 12 runs if one of the other
devices failed after the replace. With the series it was 0 of 12, and
without patch 1 again 12 of 12.

Would patch 1 be acceptable with this limit in the commit message?

  The RMW cannot verify metadata or NODATASUM data. If the source has
  wrong or stale content there, a sub-stripe write to another data stripe
  also sends it to the target, and can overwrite a good copy.

Script to reproduce the loss on for-next:
https://github.com/Styx85/btrfs-raid5-raid1c3/blob/main/tests/replace-write-race.sh

Thanks,
Christoph
