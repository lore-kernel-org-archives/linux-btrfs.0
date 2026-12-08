Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796723533;
	b=Q6zsjTw/+E8tz7phRjKORNgR3Fqj3pbMLlsC/Hb71YJe+/C4RwkTMH3ax8QpKUUIBqL/
	 17JmHkJLTFS9nO1fDrE4g5LdFs0wToc8HIVSzNwAQLXYPJh4KbERKaiFUaw3Y80H1RGAl
	 Fl6oLMwdIQANfi3hC2wducboeK3j8g4MgDwO7hVqUvLXs6IlmXIrroD5Oof2iw6Y2Eig8
	 26VtOKc61kbWK5CyF23w7ORc8QaU37LV/qxORNWCmKRskGFhbCbfjtcEvII4RWrDPr2Wn
	 Kgmq07DayiRxn7H5It+pwT+e/WAn7uPx5w9IGdJyWyQ97sNuUI5p+eBCSSIfj/RFljQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796723533;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:From:To:References:Content-Language:
	 Autocrypt:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=ar2f5jWHUNbHtiWs9XRPCrJ0zj1L9FTEnkXc/coHL+A=;
	b=bY89ailfOVFf+tbaxNKQuwu6Meou0riVYrmC6luTCk2fXDVNH0dgV+FVRFTNpMi6MFdx
	 0M63WCQKvjdqRCvN/3WQgyFjFn9punLti2Y6g+4aVminWavvw8q5DKpSMsYXId0k4DmEi
	 naJtH6QTpkH9LLRUN/j+dsfjQDKRmuMLmRsWMjbCoRUKJQi58nVUb9bcPKktQ+1Jznj9p
	 pLC1xoTMMBGPPciHziw6xTLS2MXKAAzbkev06zb31XTfurMYSnHgIR4jfN9oDlLLAQLba
	 yqF8PuMCtI/6MYyzsjDP2FSCOjkNPQuFMTuouhcE2VVQ5U4eraFSi+fV5vQ5Le6e8Eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=V9LT2wt5;
	arc=none smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9C50606A31D
	for <linux-btrfs@vger.kernel.org>; Tue,  8 Dec 2026 09:52:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9C50606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=V9LT2wt5
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c530a7692bcso410182666b.2
        for <linux-btrfs@vger.kernel.org>; Tue, 08 Dec 2026 01:52:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796723531; x=1797328331; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt
         :content-language:references:to:from:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ar2f5jWHUNbHtiWs9XRPCrJ0zj1L9FTEnkXc/coHL+A=;
        b=V9LT2wt5iZIK+67zNRag85BrJmmAjdOARkjvyencZqUx3fLLxx6oNu4gwL/2/hKTcm
         ydHeNAYiBrJmblm+qH2dd5BX9nyT50AR/b0dOPK26NdAjnBvPH5PStlFEjREROLCi/oq
         BiwfwS8GoUGMJvJ2q2dP5cdzQv++SW+/5gFMIoHRtadbk7nw53WZ+5yNC7Gvpnq0o857
         ZXqrg40F5MVlRPCFu/9OA3zX4QYMIXpyzaZc/JoN1ZGzi5ZueXNm/vNKDzVP/LT52KU3
         vw4jn0z4DQ3T2yCXIHy5X+X1xWhbj/6pnxiiGJ6K1ie8h6m3G9BA+7C4PANDAq4ZZxI2
         S0bg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796723531; x=1797328331;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt
         :content-language:references:to:from:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ar2f5jWHUNbHtiWs9XRPCrJ0zj1L9FTEnkXc/coHL+A=;
        b=gaYEBwE14DfSbY5r2ALVAeQuGugMp95o5VAbpacNZXdA9RCSc3NTVxmLt26pJiM4Pn
         oWCyfrtSh61W3Q8EuGSpu2jk/7GXuu6ZIH/g2VJTYT45G7SOuaMIWLxv7SL7L/uLxUCU
         20uf1pqhQln6cBCRk4jwNPt8vOsvPCRdjYH21xxtZEkDxROLEFXigNgF2FPf74w8mkDl
         r9n26qqZ3rssiAR/tb6K3fpIrDxWxse35DggQucMoPDvEt4uCSEBQ8wgzHfv7RSRdsWU
         VKqu7hrBSqWGZkRmln1AEcs7Bq963pFgqJyyqYIYg8Vl33JQwUFtbQQMbG1WzL4X6nIY
         Gjjw==
X-Gm-Message-State: APuU4Z/PNirUL3vrRQLjLkMenXin8A3fkUBpdDtqoWLzQq9SldmY7Scx
	XqLzDQGa7TFN8I9whsmL80pPXolcKDGfMnwCx5Lt1M6275HfSgtcxwNme6v73baXAZQcaxz7pMn
	uZ3S+jrg=
X-Gm-Gg: AZFdTZeybZzKmd4DfnGBeuctPfvSWWfoGAYz5k8u9nYuT1UjtX0gXO0UH/AHefA8lxU
	CnU/+ZCf9IFwZSkNtOD4a5poSCF9jpXN7tQdPv6nYhZBEMujEF2J6Vnqfcm1AuJH4J2R4xQbWTF
	lmrKltROeKtdLZNwbnzH5q3jvuIr3u3AtlYFyBuO3yTEXVIKPkGkGjf8b2t1qBKyujl62sH1TfL
	8Mp6kJjKDZKprPjb4KFvFK17cjZKjTxaEuctH7onJeRZJcb6tBkzwql0TgchKiTeZ36ZC/ynMHY
	IoH4mv8DokZsiBzjc4r7FBlilh26JzOO+cAVRD+jTDkWS0WaRKXrzwsgtY0ONC+/XZ/YzwhoArw
	u76siwCfqDvyYuZhWbJOjZq6bESWAU0ZvZUMtG+YUC44mnoW794ws/l8iewiBZUZr2CNuz49zlk
	59lMRlLjczLr8TVKJ7QU+uF5J9+orX22pnQoINeo26OELf7nqVyHuIob6ir5A9ULamzSyqExTQL
	ptQjRDYnBiAq202uwvojKyO5PAM1ct2mk2bOFjcltyMifwi219TPY3dqX/iDyB0jJQvMUpQDh+2
	+9qB+oJf5JhzLYlAfpA3
X-Received: by 2002:a05:6938:a00d:10b0:c55:4874:e8e8 with SMTP id a640c23a62f3a-c557291f82amr144158866b.9.1796723531251;
        Tue, 08 Dec 2026 01:52:11 -0800 (PST)
Received: from [172.16.0.229] ([159.196.52.54])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bd2066asm3523503a91.7.2026.12.08.01.52.06
        for <linux-btrfs@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 01:52:10 -0800 (PST)
Message-ID: <7ed8e085-d0b2-406c-8e7d-8aab062d2ecc@suse.com>
Date: Tue, 8 Dec 2026 20:22:03 +1030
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
Subject: Re: [PATCH] btrfs: always bounce direct reads for inodes with data
 checksum
From: Qu Wenruo <wqu@suse.com>
To: linux-btrfs@vger.kernel.org
References: <95ab7e00c65fe7ecc21278a359b0173a631d94bb.1796717222.git.wqu@suse.com>
Content-Language: en-US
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
In-Reply-To: <95ab7e00c65fe7ecc21278a359b0173a631d94bb.1796717222.git.wqu@suse.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



在 2026/12/8 18:37, Qu Wenruo 写道:
> Currently btrfs direct reads go directly into the user pages. If user
> space modifies the buffer while the read is in flight (e.g. a Windows VM
> with cache=none), the data checksum verification may fail even though
> the on-disk data is fine.
> 
> A false csum mismatch does not only output warnings, but also increases
> the device read error counter, which is persistent thus should be avoided.
> The write side is already handled by IOMAP_DIO_BOUNCE.
> 
> Avoid such false alerts by:
> 
> - Always bounce direct reads for inodes with data csum
>    Unlike the XFS lazy bounce, we can not afford a false alert to
>    persistently increase the error counter.
> 
> Some extra changes to support the bounce of direct reads:
> 
> - Reject NOWAIT direct read with bounce
>    The same as bounce write path.
> 
> - One extra bioset
>    The original bio is from btrfs_bioset until the bounced read is
>    finished. Utilizing the same bioset for bounced read can drain the
>    bioset and block forward progress.
>    Use a dedicated bioset to avoid draining the same btrfs_bioset.
> 
> Signed-off-by: Qu Wenruo <wqu@suse.com>
> ---
>   fs/btrfs/direct-io.c | 119 ++++++++++++++++++++++++++++++++++++++++++-
>   1 file changed, 118 insertions(+), 1 deletion(-)
> 
> diff --git a/fs/btrfs/direct-io.c b/fs/btrfs/direct-io.c
> index ca0311e352a5..48f86737e234 100644
> --- a/fs/btrfs/direct-io.c
> +++ b/fs/btrfs/direct-io.c
> @@ -35,6 +35,12 @@ struct btrfs_dio_private {
>   
>   static struct bio_set btrfs_dio_bioset;
>   
> +/*
> + * Separate bioset for bounce bios, as the original dio bio is held until all
> + * its bounce bios finished, allocating both from one bioset can deadlock.
> + */
> +static struct bio_set btrfs_dio_bounce_bioset;
> +
>   static int lock_extent_direct(struct inode *inode, u64 lockstart, u64 lockend,
>   			      struct extent_state **cached_state,
>   			      unsigned int iomap_flags)
> @@ -737,6 +743,101 @@ static void btrfs_dio_end_io(struct btrfs_bio *bbio)
>   	iomap_dio_bio_end_io(bio);
>   }
>   
> +static bool need_read_bounce(const struct btrfs_inode *inode)
> +{
> +	return !(inode->flags & BTRFS_INODE_NODATASUM);
> +}
> +
> +static void btrfs_dio_bounce_end_io(struct btrfs_bio *bbio)
> +{
> +	struct btrfs_dio_private *bounce_dip =
> +		container_of(bbio, struct btrfs_dio_private, bbio);
> +	struct btrfs_dio_private *dip = bbio->private;
> +	struct bio *orig_bio = &dip->bbio.bio;
> +	struct bio *bio = &bbio->bio;
> +
> +	if (bio->bi_status) {
> +		cmpxchg(&orig_bio->bi_status, BLK_STS_OK, bio->bi_status);
> +	} else {
> +		struct iov_iter to;
> +		struct bio_vec *bv;
> +		int i;
> +
> +		/*
> +		 * The original bio is never submitted, thus its bi_iter is
> +		 * still untouched.
> +		 */
> +		iov_iter_bvec(&to, ITER_DEST, orig_bio->bi_io_vec,
> +			      orig_bio->bi_vcnt, dip->bytes);

Sashiko has a review on this part using orig_bio->bi_vcnt.

> +		to.iov_offset = orig_bio->bi_iter.bi_offset;
> +		iov_iter_advance(&to, bounce_dip->file_offset - dip->file_offset);
> +
> +		bio_for_each_bvec_all(bv, bio, i) {
> +			if (WARN_ON_ONCE(copy_to_iter(bvec_virt(bv), bv->bv_len, &to) !=
> +					 bv->bv_len)) {
> +				cmpxchg(&orig_bio->bi_status, BLK_STS_OK, BLK_STS_IOERR);
> +				break;
> +			}
> +		}
> +	}
> +	bio_free_folios(bio);

And this is duplicated code of iomap_ioend_unbounce(), which also 
require exporing bio_free_folios().

Will instead use a different iomap_dio_ops for the bounce read instead, 
and use iomap_bounce_read()/iomap_bounce_read_end_io() instead.

Thanks,
Qu
