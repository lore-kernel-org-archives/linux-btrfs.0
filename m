Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796903671;
	b=051OfbnbNBZzzEwa8ZV+dvVFzvRFWmnOrDHoWinjevTsEZ5C8V7AUwIc/IJsC9XyyCIY
	 bMyNYzSXFbi12DYTokeqsgumDgYJQpVZT7N2n3eH1cQTFH56g1V5hvponyfaVYqGpPEyH
	 3CaReLFsZGki2Uremvn2fbzR9R+TLFQtULHYgE02FAm5Imu6Gs+Udpr1o0y41axqpYOh/
	 +YCnT0OpvfSYneUoz3Qc84Z0lJdo6e145B101kxBk9Km3nIPW/3y+X+Gvktzh4B+kYLzB
	 FQyg145w77/Bs1/I6aNWxdPZS2CSgULnLgTge3o/LKsohyKXN5ENU/eycO15syAY68w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903671;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=yDpDkD/SFN5ZmLKc/5lAFufnCF5g/yLN/jKCqbEM28c=;
	b=YgKMHtKyTUaksfcim0dAtHsep3GC7BpscRapqBgYVm8rZuKdz3Mu0hOx6SKwsSWdF2pr
	 shiW2aAussDK6vJbh5VZd2sLicIZdKjU0ZpGjQeFDeiOJmyYWoxKIZ3kxZOzPATiTHogu
	 xTxxmG1wEB/gHX/rP4uaiRCsWwNMPPEAt3k8aaOByBfuZ3T26mJEcwPST+jo2GDHxpwtq
	 oUpDvhmb/5QMcFDRsTyoBeQi15HNd+CWp2aSJ+JJUAbpiWQsV1iWsGznctY2Z60yiM+so
	 4kuUGlO1l1aET6oaK547Z09BL+G0BEbnKkbskdh2LKEBH63vVTJLyK8tV0cNB7oZHLA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=J9fFZ5k2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78F5B606A32D
	for <linux-btrfs@vger.kernel.org>; Thu, 10 Dec 2026 11:54:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78F5B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=J9fFZ5k2
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bc22955e6cso2673625e9.0
        for <linux-btrfs@vger.kernel.org>; Thu, 10 Dec 2026 03:54:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796903670; cv=none;
        d=google.com; s=arc-20260327;
        b=jbrss8IWS1mcUXkAFvOLfn7AHS1BEVCa0WjozK75VPz4XF7OUG0QxC2hBLRCgMVmbh
         GRKRF49X2Xe8L/oe0o0fUzMBxmvw6cbXKbASSLRojpARg1hQ2NKVX+0tmkovLsyIlzyG
         27Qg4KYlGp3luUSj4YPUdYCRMaRdlH5ApxI1XOuzvlc77oDbsYjF3hS2JUfxq3rA9MUq
         6XJkvR4H/yMM+p9580YWzGr05SCufn9qQFn+smiHely9/7xLVfrFiJgCPy+wapSIyMDi
         wbndp+il+a0gmudTJb2KveQz55z9SO8SWHIC5Y4G4vgsiXXnvEH4IU4+7H4KBpNsheBr
         6pqA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=yDpDkD/SFN5ZmLKc/5lAFufnCF5g/yLN/jKCqbEM28c=;
        fh=potrxOYZAqY7ZR4u110uZcYA2OQKrpnoqzDu8MkTEJg=;
        b=PQSYr1aZqCJZFnoRAQWJrjBn16xk5Tg5qhc/Cz46ZWDA8ms8YdrVmmytvTvsJdTgce
         MB9iqGvZTwYimUpIEM9n+7bhiZVH39y6DWIKG35Nl3BB/zA/15RqUNP2Ez0Tw/xYwLYE
         UbqAs8jdHWVK0UC/OESyCsMH6VnISo3oIv511hjGHhtNNDpuYGC8FaUUTndawWZZ1FNu
         w3QMpsmDaKEnXsZkB0f7oDSmZzsGAnNr3K56clnnR7FFEv0TvFwh4y/968FjZgp38iO5
         tAu/49Z6xwzdKMJ0Bw20nLRDnW83ldnuVUDVvn+9xe+mC36YO5m6UfvOgPg2PtKCeCVC
         s70Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796903670; x=1797508470; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yDpDkD/SFN5ZmLKc/5lAFufnCF5g/yLN/jKCqbEM28c=;
        b=J9fFZ5k2cajajhgNs62eNrvwvXBLvL6hNcWuymJDSnrLTDW3L33kg3MO+Rq3pPriTD
         qnLF64uFJfm7q1x06T1a+LdjjOB2hE1tB8xPX7xcmcHBDQsY3KdbVwc9ZOuI1IuUg7+d
         yNYOAGGDIouAZzJc+1Tr0SwoYu2Wcl7nQCd+SddHZYoZqtiNnb345jDcXdEvOscl0dJW
         l7K7KYcwgjKaNR90OvhKPaybo488wOvj5nGt2114mgxHcIsFI89iV9u21nGA/AjO07Q+
         uWMbjzKEyDhnrtMCLbyB6qq8YWW//ymyXhB1X/iSwtsoZWXFg/jw0v+XEghvzamjxl5F
         C2MA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796903670; x=1797508470;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=yDpDkD/SFN5ZmLKc/5lAFufnCF5g/yLN/jKCqbEM28c=;
        b=mBl6jI8z1ta07xce22thF0YUFstpL5zqNJ+jPXQKsZvVHBN4NeJmpHBKmFdcY16cat
         eQo9hyP3Tk92KTjj9Jk9WdDo2JC/6dHbGyOP+ije2qXyGLsaL+eV3ECOvPXCH4hJE1dD
         otA0JEpkLhv/91xtDNvqbPh83G6QNVCE3i88V3Iym7857UEZYhErUBsCXx8C/BNfMyYH
         q3cSy0Xu3CJliFhcnNtpTgGu32SbMb2QbM9ZizRaBuONBaJCHLzhM+nt5lPOoxG93Pxp
         c3GlPkEjf/G8t1jnMMQn4SJXlPo6fr3xdGqkl9AbEu0XS0AYDZtZbcZ20BCaxF78Sr7I
         2Zbw==
X-Gm-Message-State: APuU4Z+UNqQfIVSga65N9kikbl+ZMZOjDO0bfTB3Q4BKmi9vgtQw3lRJ
	q5TpHA7tT2GgV6pIV/l16+OFHrv/KybdqFhyAbB8M9mX5uzD67uhhbUYRmSl7xnWBDucbn0ULGv
	/4jc0GfG1BBVCf3LjR+s7SH3ZPrS7iJTN9+hDegwz5w==
X-Gm-Gg: AZFdTZeOJ9u/R/xWHuA7exKii4CRbkK/R6Rp35Abu9UWv1jNt6Ao0IY5S0HkXaivOCA
	3k0iQvO9eOX6pqY3RNSuZjBinCV3+ewKCixxizxiXk+qcvStfmmNDzm+IsH8pXumg6SnQhZsxAo
	lLdKnD/HeQhYWrZhAJUF38RPS7aWzEwLkEAq8OyRW2oX4IEhTXwaJM0C2625fAniuUR4LAZXWaj
	mOsSgIYEi6043h2cJ9qWVLPEJxmj0ejOaVHhJs0wOPkFLNtZ+a5B5vdG4w4lTJJQhQUelMNhWCE
	Vw/ZIj++H2LqLvRlPJpyyi1ffcNlH+SjGt93DSNn35e3Xqtg2IA7N3L8b425tvUIrOhSLunHe5/
	7Gkdo3xs9/Y4FeaSoP2MjoTZYgVxHDbS3YCkR8TNzn8nmjz4+Ba5ALZ8BQ11RpESKADapz0iq47
	poI1r+q8WEZFhZxNNKCEZmAVvJ/F0lRhjrpH/usdCVjmIs1xBS0O+je2w1
X-Received: by 2002:a05:600c:8b85:b0:4bb:5c92:ce22 with SMTP id
 5b1f17b1804b1-4bc0ed2ff94mr104036935e9.8.1796903669647; Thu, 10 Dec 2026
 03:54:29 -0800 (PST)
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204143939.2275221-1-johannes.thumshirn@wdc.com>
 <20261204143939.2275221-2-johannes.thumshirn@wdc.com> <CAPjX3FeVeJwzPSeCGjwk0bS7yA3zhFOGkE2aB+ofCMfixKExpA@mail.gmail.com>
 <11e3262d-c82f-4aef-bcb8-0c3e2026e2fb@wdc.com>
In-Reply-To: <11e3262d-c82f-4aef-bcb8-0c3e2026e2fb@wdc.com>
From: Daniel Vacek <neelx@suse.com>
Date: Thu, 10 Dec 2026 12:54:18 +0100
X-Gm-Features: Aa3M54qwsUK9zvv-xfyUibe6LSeeWfk196nV4uqh3Axj9zyPlTez9z9cZQqqW3M
Message-ID: <CAPjX3FcDUoNrB6MXC4VYHd4_q=TYYcJJuc96xx6MiG_vLFkt_Q@mail.gmail.com>
Subject: Re: [PATCH 1/2] btrfs: zoned: keep active zones for a metadata
 block-group switch
To: Johannes Thumshirn <johannes.thumshirn@wdc.com>
Cc: linux-btrfs@vger.kernel.org, David Sterba <dsterba@suse.com>, 
	Damien Le Moal <dlemoal@kernel.org>, Naohiro Aota <naohiro.aota@wdc.com>, Qu Wenruo <wqu@suse.com>, 
	Boris Burkov <boris@bur.io>
Content-Type: text/plain; charset="UTF-8"

On Thu, 10 Dec 2026 at 12:45, Johannes Thumshirn
<johannes.thumshirn@wdc.com> wrote:
> On 12/10/26 12:40 PM, Daniel Vacek wrote:
> >> diff --git a/fs/btrfs/zoned.c b/fs/btrfs/zoned.c
> >> index 23c79191a7d8..046bd120b4fc 100644
> >> --- a/fs/btrfs/zoned.c
> >> +++ b/fs/btrfs/zoned.c
> >> @@ -2763,22 +2763,32 @@ bool btrfs_can_spare_active_zone(struct btrfs_fs_info *fs_info, u64 flags)
> >>   {
> >>          struct btrfs_device *device;
> >>          const int needed = (flags & BTRFS_BLOCK_GROUP_DUP) ? 2 : 1;
> >> +       int meta_switch;
> >> +       unsigned int seq;
> >>          bool ret = false;
> >>
> >>          if (test_bit(BTRFS_FS_NEED_ZONE_FINISH, &fs_info->flags))
> >>                  return false;
> >>
> >> +       /* Keep enough zones to switch to a new metadata block-group. */
> >> +       do {
> >> +               seq = read_seqbegin(&fs_info->profiles_lock);
> >> +               meta_switch = (fs_info->avail_metadata_alloc_bits &
> >> +                              BTRFS_BLOCK_GROUP_DUP) ? 2 : 1;
> >> +       } while (read_seqretry(&fs_info->profiles_lock, seq));
> > What's the lock good for here? I fail to see any justification. What
> > could possibly race here? What do I miss?
> Apart from one access (in btrfs_check_active_zone_reservation())
> fs_info->avail_metadata_alloc_bits is always accessed under a seqlock,
> to guard against the write in clear_avail_alloc_bits() called from
> btrfs_remove_block_group().

And what if that write happens right after the read_seqretry()? I
still don't see how the guard is effective here. (not that it hurts,
it's just useless, IMO)

--nX
