Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798059786;
	b=xSFczQ65xivx4ZiWMte7Opxfobe9MIZuD1BrYtWSV0OMuYCF0JFdT4DVj5vS3fmfMEXp
	 32UXE0z7xyIi82WJy5n1sa93HMRH2lr1Yur6nhL06wo1jMQSjKdSSF/uqpoO+1tf/AOJy
	 ey96ha4+YjjvP+XPujAH7sUrviRN45LZVF3nr53xwJUeF+u3y3tkWpA5Cx3+ghdJEPvxe
	 fCXK0Wd34RnYUpIyz/UGdIfiFO8XUNXL7bcMwbNDmEPALVd72IhDWr2lLWECiUZAI0Dni
	 D78kfGuSxNQVi5pOVxEBzRmjoCgVArzRQ4hoZbpyRM+qe5ZsZKjcXrZXgv9YsmoYE7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798059786;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=ZYY0Pb1BcN5VY/ANkFS18w+K/f6rpX9pXg7HorLMAhE=;
	b=YgCoxX7BGsO6UZ1ypru4V8R/RKZLBvKAN/D/FXI23lNM03usnczwrmHK4BkVWEmoZ/GS
	 7hyWjv6Oh4cu4ihTnDmMaZXUQ2J2r79kdz/INjbZxyCgqCCjOH+KsyMGBUklMkWPMiXUF
	 qJRreSrEecpztuuZmDt7xGBdhyLMlZ5aDNA3q4nHpPD1wzSjqQvq1MuQtSEb/sUEnHGBp
	 8iaiS/A4orGaBRlBJSi/Mo5hU+xEO6+Yewm1FSa5oK+Zm5DraoOen/i3/VFSxnUk6X32O
	 AuBjjwK2/JDhocmckZvWjKFceLPYjA5Al1SkzkwSP9JJ1KRFVfkueBzxECoc3xThIUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=O5wXpA36;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8FD6606A31A
	for <linux-btrfs@vger.kernel.org>; Wed, 23 Dec 2026 21:03:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8FD6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=O5wXpA36
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so15893615e9.3
        for <linux-btrfs@vger.kernel.org>; Wed, 23 Dec 2026 13:03:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1798059784; x=1798664584; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZYY0Pb1BcN5VY/ANkFS18w+K/f6rpX9pXg7HorLMAhE=;
        b=O5wXpA36mOLyUo4wJqGZyJM7PH4/6gAW3Qd48TjfBNjchxbiKy5f6cYZ47cTLhEZ3n
         d2/f3AJIOqlFdweUOcAe7Qx2A9tJCaqgMFeynKeWYys8mwvhvjPmiciIzUsKUx5ZkO3q
         OIozOzQVo80HLiMaZMQCFXBakJ3x8cCg1LTb3TuvoGUd0ccHW7kBiUBJt9l5JLjHftF2
         WkIXRMMLDbTu6R4KUK+QgAHX3fwykPLTpWpNZeJHl4s/WHtWXDStuo3KQMOFpI1pSgyw
         eB8YbLerIumv81B+beB/I6b8tF5SZEuyVEb39WXfhIIVTisimYl0IesyQVDkEg+g7BSK
         yLYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798059784; x=1798664584;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZYY0Pb1BcN5VY/ANkFS18w+K/f6rpX9pXg7HorLMAhE=;
        b=QhX3yLki1wBR6kk0GsyJ6SkXJYbRmR7wqbD6xA000dESt4WIM3hOyRLhtX2tNJHkMm
         48pd2Xbj1V+xERyew71oT34hZNDuE8l78U4z9/2jBV4xqC5cFOPMil5VOxKKqe8uMfD0
         b4ejF2TVWwkV1aWg+Ufn6yFgJsnYIZSOnR61kH9vd+CXtu+mFc4JtMjyWsdeukqYZBwu
         sMSpj4P3Jg5yg1zhRT3dR4M1ooxwOaFlPJTg799ohBwy+uYlFcBo9q0V6FZf34105toU
         2ODLtnCaefKemynd+8JmHVY2baJnchgzTrMALunMVTlpwe+js8uBODUqNDmNHJdarM+x
         qo7g==
X-Forwarded-Encrypted: i=1; AL+hErEeg2vT0Wbno3wiAupsT4j+ORZs9Dao4ihfeWu9PR6FVGrcu34t0PhEm4ns306KfCWjIQTsZjMNNUZcZg==@vger.kernel.org
X-Gm-Message-State: AB4q+uHf9q3vDXsbju3SSkPJbKS7TQ1YXo/QGOu0zjwDt7dqTN9iu6+p
	hnDlXh/6nSDZAxREkONgQbFx+Yue8u2RJK0KYftpZgynlq8Z7SUhCM7BCqw2wJ+Fyc9IJ6/zyXc
	RQ3CzCP435Q==
X-Gm-Gg: AZFdTZcdcAnmHaWmjRsQ8QXDzlotRJl0/OIP7WHbfKDd5fnykJSccdfXShMrJ17Pax/
	tI+QuKe2LkVDEyGqp9LrxCPHMAVjvUazdrl09N75S3JJ8BKw/ub76IyyvgytgabEHJ4RJVRQNvA
	bvBkonafRnpRB+V2o8x08D7meiEVGjDDolfzahOik2POY87FUPq/mKppffD4qReSBTCSmxxY4qJ
	8PaoZ0qeyxWQ49o5rB+ebbl5r3fZ36CGN6SU7bRRTrcapJYXx9XQn/NMO4LE9dnZwNRuaG5ALv4
	gszAixjMUSv8GwHxAEL8KOFM5jZiVRb4uVF1m+wwGcOI6tL3Yfve3fTQLaXlG6BurjNRdIBdx6L
	354Bnyf0YKVSwksftW6lFdKrveex8YxxgrypFU9xVgPQpsWG80bjtRnCUO6WKxR1YNaIheF4J4A
	sH5b5/KOTKLoM7JclMwlrkpNyjDKU6MP+q8aiH/jBSm5gOlL7J4pg1+iEVCEB84UA1OE69jFS6z
	TLfniePTlbyOqu3uAUnsBh9/sOb72OHoZJZ+onpb7PqKsqBRrbmU+LP1XCQw3WIorpVog9H6OXV
	ggGoyGUuxQXDMnCNy0EQgJNnpMwdN3Wmh1ACvQ3q2e8=
X-Received: by 2002:a05:600c:c4a7:b0:4bc:3081:996 with SMTP id 5b1f17b1804b1-4bdcf8b9130mr120377355e9.25.1798059784066;
        Wed, 23 Dec 2026 13:03:04 -0800 (PST)
Received: from [172.16.0.229] ([159.196.52.54])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce43c12aed8sm6906900a12.27.2026.12.23.13.03.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 23 Dec 2026 13:03:03 -0800 (PST)
Message-ID: <5c123c74-378e-4485-b0c1-8c95d2b68df9@suse.com>
Date: Thu, 24 Dec 2026 07:32:58 +1030
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 1/3] btrfs: raid56: do not repair data reads in
 rmw_workers
To: Christoph Berliner <caberliner@gmail.com>, linux-btrfs@vger.kernel.org
Cc: David Sterba <dsterba@suse.com>, Chris Mason <mason@kernel.org>
References: <20261223201201.1496716-1-caberliner@gmail.com>
 <20261223201201.1496716-2-caberliner@gmail.com>
Content-Language: en-US
From: Qu Wenruo <wqu@suse.com>
Autocrypt: addr=wqu@suse.com; keydata=
 xsBNBFnVga8BCACyhFP3ExcTIuB73jDIBA/vSoYcTyysFQzPvez64TUSCv1SgXEByR7fju3o
 8RfaWuHCnkkea5luuTZMqfgTXrun2dqNVYDNOV6RIVrc4YuG20yhC1epnV55fJCThqij0MRL
 1NxPKXIlEdHvN0Kov3CtWA+R1iNN0RCeVun7rmOrrjBK573aWC5sgP7YsBOLK79H3tmUtz6b
 9Imuj0ZyEsa76Xg9PX9Hn2myKj1hfWGS+5og9Va4hrwQC8ipjXik6NKR5GDV+hOZkktU81G5
 gkQtGB9jOAYRs86QG/b7PtIlbd3+pppT0gaS+wvwMs8cuNG+Pu6KO1oC4jgdseFLu7NpABEB
 AAHNGFF1IFdlbnJ1byA8d3F1QHN1c2UuY29tPsLAlAQTAQgAPgIbAwULCQgHAgYVCAkKCwIE
 FgIDAQIeAQIXgBYhBC3fcuWlpVuonapC4cI9kfOhJf6oBQJq3ujyBQkUpLw5AAoJEMI9kfOh
 Jf6o8OIH/0mqW+TQM4m2x3hCsnK+oB4yJH1qnGvIhFF/Lhs48wI02sGh6/4aA0hkCDfd9LHQ
 +ci4FUepZ9y4VS01+oIExbg/8ytzGYTzLtb44jK2GBOBVSJkMiha6jp22XFt7WUkT/tvbreu
 WWdGsaJIRQaZChy7xsMI8lqQ2WdmluZJ4LT0wD3l/l6QU1ZseMGySebdY9sVOQEOJNV7Qj92
 /KOAFNmeZshV/qDI8Iw1RTs6TvLqCcqmlZLCmJkYSVhT1RonWRren8xIRcFEgMe004IDnt7V
 qdQhk/nhTS9x9MBAhMRl0TTE1VKDLvVALsud3iZLrmmtYvwPApzGJk052f0m28vOwE0EWdWB
 rwEIAKpT62HgSzL9zwGe+WIUCMB+nOEjXAfvoUPUwk+YCEDcOdfkkM5FyBoJs8TCEuPXGXBO
 Cl5P5B8OYYnkHkGWutAVlUTV8KESOIm/KJIA7jJA+Ss9VhMjtePfgWexw+P8itFRSRrrwyUf
 E+0WcAevblUi45LjWWZgpg3A80tHP0iToOZ5MbdYk7YFBE29cDSleskfV80ZKxFv6koQocq0
 vXzTfHvXNDELAuH7Ms/WJcdUzmPyBf3Oq6mKBBH8J6XZc9LjjNZwNbyvsHSrV5bgmu/THX2n
 g/3be+iqf6OggCiy3I1NSMJ5KtR0q2H2Nx2Vqb1fYPOID8McMV9Ll6rh8S8AEQEAAcLAfAQY
 AQgAJgIbDBYhBC3fcuWlpVuonapC4cI9kfOhJf6oBQJq3ukKBQkUzDspAAoJEMI9kfOhJf6o
 SNsH/1ysUWOKmzY0rGS3ZdS61QgqMGhSWD/EJ4UiPw+xO4l4+GtX0fOAqxqsmBKqje3vyhBa
 Z5o/1Y+gNiN+E6RBcSz4b1TAd78sQ2bvT5DWOvBjeeVxHdiuQMIn4S8xk5ZpySBw5ifjoiuL
 0M33UVtJOzM8yfAeL+d/Rp4leJw72SutjkLyZTG/gJIp4pJGD/kFHn24OLL0IxEcO0gOekNZ
 os5e1R6jAJ2ILk7+MDnvU8wXHcCiVzuDhJLI1tih1uUIE50muHQJWbYuVBbdJeu8WlIDDssx
 UOCxLylNG3gDXV5MhLubPTOpp9OiFc/XC37nvkgEcrlmlOFBv4/NJCbECpo=
In-Reply-To: <20261223201201.1496716-2-caberliner@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



在 2026/12/24 06:41, Christoph Berliner 写道:
> btrfs_raid56_end_io() runs in a worker of rmw_workers and calls
> btrfs_check_read_bio() there. If the rebuilt data is bad, the repair code
> submits a read of the next mirror, and btrfs_lookup_bio_sums() may have to
> read a csum tree block for it.
> 
> If that tree block needs a rebuild too, the rebuild is queued to
> rmw_workers. When all of these workers are waiting for such a tree block,
> it never runs and the reads hang.
> 
> This can happen with raid6 data and raid5/6 metadata, as mirror 3 is tried
> after the first rebuild. I can reproduce it with one device missing, bad
> data on another one and the page cache dropped in a loop.
> 
> With raid5 data there is no other mirror left, but the last patch of this
> series starts with a rebuild and would add that case.
> 
> Fix it by handing over the finished read to endio_workers, like
> btrfs_simple_end_io() does for all other profiles.
> 
> Fixes: 7609afac6775 ("btrfs: handle checksum validation and repair at the storage layer")
> Signed-off-by: Christoph Berliner <caberliner@gmail.com>

Personally speaking I'm not a huge fan supporting RAID56 metadata, nor 
adding special handlings just for them.

We're already giving warnings about RAID56 metadata in progs docs, and 
all future RAID56 related improvement won't support RAID56 metadata, 
e.g. RST or variable stripe length RAID56 chunks.

But until we completely dropped the RAID56 metadata support, I guess the 
fix is still needed. So:

Reviewed-by: Qu Wenruo <wqu@suse.com>

> ---
>   fs/btrfs/bio.c | 21 +++++++++++++++------
>   1 file changed, 15 insertions(+), 6 deletions(-)
> 
> diff --git a/fs/btrfs/bio.c b/fs/btrfs/bio.c
> index c715c452ab9..456ece68ef7 100644
> --- a/fs/btrfs/bio.c
> +++ b/fs/btrfs/bio.c
> @@ -396,18 +396,27 @@ static void btrfs_raid56_end_io(struct bio *bio)
>   {
>   	struct btrfs_io_context *bioc = bio->bi_private;
>   	struct btrfs_bio *bbio = btrfs_bio(bio);
> +	struct btrfs_fs_info *fs_info = bioc->fs_info;
>   
>   	/* RAID56 endio is always handled in workqueue. */
>   	ASSERT(in_task());
>   
> -	btrfs_bio_counter_dec(bioc->fs_info);
> +	btrfs_bio_counter_dec(fs_info);
>   	bbio->mirror_num = bioc->mirror_num;
> -	if (bio_op(bio) == REQ_OP_READ && is_data_inode(bbio->inode))
> -		btrfs_check_read_bio(bbio, NULL);
> -	else
> -		btrfs_bio_end_io(bbio, bbio->bio.bi_status);
> -
>   	btrfs_put_bioc(bioc);
> +
> +	if (bio_op(bio) == REQ_OP_READ && is_data_inode(bbio->inode)) {
> +		/*
> +		 * We are in a worker of rmw_workers. A repair may have to read
> +		 * metadata for the checksum lookup, and that may need a rebuild
> +		 * by another of these workers. Do not wait for that here.
> +		 */
> +		bio->bi_private = NULL;
> +		INIT_WORK(&bbio->end_io_work, simple_end_io_work);
> +		queue_work(btrfs_end_io_wq(fs_info, bio), &bbio->end_io_work);
> +		return;
> +	}
> +	btrfs_bio_end_io(bbio, bbio->bio.bi_status);
>   }
>   
>   static void orig_write_end_io_work(struct work_struct *work)

