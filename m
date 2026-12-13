Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797192584;
	b=ubdVL0+yuR5/lnZCKU/EarZoTD1iVot8uewSV/+h6LHK1JhrSdPIj9WsqsZTWvrZ+JqV
	 C8bH1IGUb2aDGhdpbpQUVtmtUbB3SPYXjf7M7om2DHb4YZQ7v+zh+9lMbLu+X06y0HDWC
	 IjnZ06CTo2K4DaPLtPcStoy1JgnQWyADVG0rFzxJMYIsaw8CpAzRmJOH8IPSn7jrbh2zu
	 7c270YLBrZn0yweH1HYXgD78EUo+mYVh5z0E/STUhH5qjiThuov1Ddl6OBDi6Xs7HdRvm
	 +F4umQzY9jwLU680bBkO9qnqX9Kv9QdaMVWIYX3GVZvY5NAVvStGF8SxOsn/DKLlxyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797192584;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=o7PyjoJyhU6SyLI9cNGpn/P9H4EGoPUzMuA8XuZd2jE=;
	b=jnLGaoS7o2iTlEiFEKDlF4YopckUDaDVOcGj19U7TyLLnTx7Fj0Lb8yj4OZUIqfWOKJP
	 PxXrgpaSfsfhxdgKt00y2E7qOIpi0YgZaKZP0LDNXoNUXO+4geWzQQo8HLPjcBNu2oCLk
	 YZ+xaK13LoG7ID4lNZaBIs6fWveSNh9/ckTcDEZ0DIeHfU9n6qHQ9hCD+OtMxfMTo/xxW
	 aUSi5lvGd6cjSx9UgMa20bEl0tmmbyYneyXto4U8Le3Fkm44NQDtV8GQGqViT/R38pRgS
	 gD9fV/Pucet3vZK6tpDelCeISKhfjO/cn8oN3pYbNxVqsip0TN0etkT8melMbJmT3uA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=gZHg9VJR;
	arc=none smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA366606A327
	for <linux-btrfs@vger.kernel.org>; Sun, 13 Dec 2026 20:09:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA366606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=gZHg9VJR
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6c507d540a1so590872a12.3
        for <linux-btrfs@vger.kernel.org>; Sun, 13 Dec 2026 12:09:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797192582; x=1797797382; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=o7PyjoJyhU6SyLI9cNGpn/P9H4EGoPUzMuA8XuZd2jE=;
        b=gZHg9VJRqPNTSE22XekA9GPyl7umCTe1oPAA1Nfcdfd2IKqQnk5+fvkoM8ydrVb10Q
         dkMFVRWbDpEq8t0X18ieeup0WBpjEc6R+FGcnMP5t368JIP7gsXfOT3RQ2c9NIR5uM3k
         +PL+Gr2Fv/5VHkfFXUEe2pjPCq82CrVpdzP12S1lUhiqn+bB25GR138Io2++eDVeuhDw
         40aWStgzRMf08HyollN7/kyHdRakHgFjvj9yNNH3Nn5/tcdQSyMUwZU2isWL+esA8feg
         8XfbdEGl8nrnjFcTpwW3YpWxkZ4enE1nHuX0Fqd6skbNMoUR2G63DAGcvHnFYFv1o91G
         GynQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797192582; x=1797797382;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=o7PyjoJyhU6SyLI9cNGpn/P9H4EGoPUzMuA8XuZd2jE=;
        b=D8dx8S118kyCgSL2SsAa4+VGJ8062R7xnB2anLs4AoTDIOWZIX4kzVYXFfFuK/2b5b
         MZ5sSy29z6nU4hjw+lRfoY2al6dFZe9xaaaP+zX7Eq50AId9yTnBQDUaiRVM1lOWY3bj
         rHcvpat2SVlzUs9Uo9I1nTrus7dMezw8v/ALhGinHankdl4qozmUt8Hmd0QhZ13k68YP
         Kyrhqhg2ZWc1BrSjqZ99mJivnP745WJA+4xDIoAVmPL+FtKtWLrhPTvPYWPHJWWOKExH
         MGkDSL2kFyoPCBAq3/L8KzRIJ2ruIvwQJ+q3dpTHzdyYyo6Ln0UZHutYrFlH9zLGbbTh
         1A1A==
X-Forwarded-Encrypted: i=1; AL+hErFYBzk7NvCzzYxLKdAJv9Bn4GRsJW6nZ+1EB0bQgRkaOMXU4MCnSxbpSGFAPuAmsOYM13oszz6ulkEvoA==@vger.kernel.org
X-Gm-Message-State: AB4q+uEOjJipgLC+aDF7+QhVXapbsd/S796DH2ACnVV6vZF0nvz/9657
	4crXwSV0FfkpfNAO/nnRu3Ev5GW2X892S6A3Qpv8SZrlhe9/k9A3pWLlSoCjntnt1eY=
X-Gm-Gg: AZFdTZc/z71CF5MFWfTGAQe5aBWirvPENpFZ5J/aIAppXxRKge1wRZ8dycFCvOnmauR
	1HPWRPJp5eaNwPISBi+nQqkRyAw+HoYscROZUgPDMre/LddHL6/hYCQ3RPI8SPA940yoAvJKVDb
	s808ww8UwxpyBek3akONzgx2K8UuhGpy8MJBUs+l46pHj+j/zDI35qwKUcMEPaFKc4/aPVBJYSY
	sKmsV5KFRvsii0luWmmZAKQ0ewy2WNtX1uBNZqo1rHuMt8WnnrULug8EG7XBttwf2cIjMkvrE8n
	mlgPwNGyskCieZBJeWgaDEo3uIQNSlBvLaZMCzJ72b3xvuFtLdESbZSkWOusW0Oo6e4KsuBXHh7
	+DQ43ecwG1eFSHdp1SOzf/+9xqbDpjPvGcnZTdXW3JDXBxyOLEc/l28Y6YWioAE3nUdezNDdIUY
	548j0wGl6JJouwWGJhTUfNW2yz+aYIUkzSABQqQIIFsjRrsSrLvLHNU8TBc7Pv5392AbQh1PD2V
	JPBfvvXZSmGK92gubsHmcUFLP5o/u4mzO5E1XeHpRNtLphAFi4dDnlLdRa+sbiR5cWctWOYFxbe
	0HKXF1UbcKeV9L9Oo3PmFEM=
X-Received: by 2002:a17:907:940a:b0:c55:92a2:9136 with SMTP id a640c23a62f3a-c55f398184dmr225948666b.37.1797192581875;
        Sun, 13 Dec 2026 12:09:41 -0800 (PST)
Received: from [172.16.0.229] ([159.196.52.54])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b30b2e7asm22453705ad.28.2026.12.13.12.09.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 13 Dec 2026 12:09:39 -0800 (PST)
Message-ID: <991b69e6-1b43-4ba0-addc-640610fc2c04@suse.com>
Date: Mon, 14 Dec 2026 06:39:34 +1030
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
Subject: Re: [PATCH] btrfs: fix NULL end_io call when submitting a repair read
 fails
To: Miroslav Cimerman <mc@raidlab.org>, linux-btrfs@vger.kernel.org
Cc: David Sterba <dsterba@suse.com>, Chris Mason <mason@kernel.org>,
 Josef Bacik <josef@toxicpanda.com>,
 Johannes Thumshirn <johannes.thumshirn@wdc.com>, linux-kernel@vger.kernel.org
References: <20261123175633.2058431-1-mc@raidlab.org>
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
In-Reply-To: <20261123175633.2058431-1-mc@raidlab.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



在 2026/11/24 04:26, Miroslav Cimerman 写道:
> repair_one_sector() sets up the repair bio without an end_io callback.
> Its completion does not need one. btrfs_check_read_bio() recognizes a
> repair bio by its bio_set and hands it to btrfs_end_repair_bio().
> 
> btrfs_submit_chunk() can fail before the bio reaches a device, when
> btrfs_map_block() or btrfs_lookup_bio_sums() returns an error. It then
> ends the bio with btrfs_bio_end_io(), which calls bbio->end_io. For a
> repair bio, that is a NULL pointer:
> 
>    BUG: kernel NULL pointer dereference, address: 0000000000000000
>    Workqueue: btrfs-endio simple_end_io_work
>    RIP: 0010:0x0
>    Call Trace:
>     btrfs_submit_bbio+0xf1a/0x20f0
>     btrfs_check_read_bio+0x758/0x12e0
>     process_one_work+0x68d/0xf30
> 
> btrfs_bio_end_io(), btrfs_submit_chunk() and repair_one_sector() have
> no frame of their own in the trace.
> 
> This can happen on the first submission in repair_one_sector() and on
> the submission to the next mirror in btrfs_end_repair_bio(). On the raid
> stripe tree, the mapping can fail for one mirror only.
> btrfs_get_raid_extent_offset() returns -ENODATA when the stripe extent
> does not list the device of that mirror.
> 
> Complete a repair bio that fails in btrfs_submit_chunk() like a failed
> read of its mirror, from the end I/O workqueue. A read to a missing
> device completes the same way. The repair code then tries the next
> mirror, or fails the read when no mirror is left.
> btrfs_end_repair_bio() needs the mirror number and the saved iterator.
> A submission that fails in btrfs_map_block() sets neither, so set both.
> Each retry runs as a new work item, so the retries do not nest.
> 
> A mirror whose submission failed counts as a bad mirror. When a later
> mirror returns good data, btrfs_repair_bbio_failure() runs for that
> mirror too. On a zoned file system, it starts a relocation of the block
> group. Otherwise, it writes the good data to that mirror. This write
> does not use the raid stripe tree, so it does not add a missing stripe.
> After a transient error like -ENOMEM, it rewrites a good mirror.
> 
> Fixes: 7609afac6775 ("btrfs: handle checksum validation and repair at the storage layer")
> CC: stable@vger.kernel.org # 6.6+
> Signed-off-by: Miroslav Cimerman <mc@raidlab.org>

Reviewed-by: Qu Wenruo <wqu@suse.com>

Personally speaking I'm not a fan of allowing NULL end_io() for repair 
bio and completely rely on the btrfs_check_read_bio() to handle it.

But that will require a much larger change, and the current one is good 
enough.

I think we may want to rethink how we organize all those endio call 
chain in the future.

Thanks,
Qu

> ---
> Found with FuzzyRAID, a fault-injection tester for RAID that is not
> public at the moment: a repair read whose mapping failed, on zoned
> RAID1.
> 
> The tests use a test-only injection that fails the mapping of repair
> reads in btrfs_submit_chunk(). The file systems had bad blocks on the
> data of one device, and reads went to that device. Without this patch,
> the first failed repair read crashed the kernel in 5 of 5 runs: 3 on
> RAID1C3, 1 on RAID10 and 1 on RAID6.
> 
> With this patch and the mapping failing for the first mirror each repair
> read tries, RAID1C3 and RAID6 read all data from another mirror, in
> 2 of 2 runs each. RAID1 has no third copy, and its reads returned -EIO
> (1 run). With the mapping failing for every mirror, RAID1C3 and RAID6
> returned -EIO too (1 run each). None of the 13 runs with this patch and
> the injection switched on crashed or hung. 4 of them also had Josef's
> patch below. Without the injection, both kernels read all data from
> another copy. The btrfs_lookup_bio_sums() failure path is not tested.
> 
> RAID10 needs "btrfs: don't drop the error of the last split bio" from
> Josef's data integrity series for the -EIO. Without it, a read that
> spans both mirror pairs can return wrong data without an error. In
> the 2 RAID10 runs with this patch alone, sha1sum read 7 of 8 files
> without an error and got wrong data. That also happens without this
> patch when both copies are bad: in 2 of 2 runs, 522241 and 522210 of the
> 1048576 bytes of a file came back wrong. With both patches, the RAID10
> reads returned -EIO in both runs, one with the first mirror failing and
> one with every mirror failing.
> https://lore.kernel.org/linux-btrfs/20261120-b4-btrfs-data-integrity-v3-1-4de4b91b826e@toxicpanda.com/
> 
> Kernels before 6.19 need a backport: simple_end_io_work() is
> btrfs_end_bio_work() there, and 6.6 and 6.12 have no end_bbio label.
> Backports can follow if needed.
> 
> The analysis, the fix and the tests were done with the help of an LLM. I
> reviewed everything.
> 
>   fs/btrfs/bio.c | 13 +++++++++++++
>   1 file changed, 13 insertions(+)
> 
> diff --git a/fs/btrfs/bio.c b/fs/btrfs/bio.c
> index efbce4d549ff..46df424e9667 100644
> --- a/fs/btrfs/bio.c
> +++ b/fs/btrfs/bio.c
> @@ -840,6 +840,19 @@ static bool btrfs_submit_chunk(struct btrfs_bio *bbio, int mirror_num)
>   		btrfs_bio_end_io(remaining, status);
>   	}
>   end_bbio:
> +	/*
> +	 * A repair bio has no end_io callback. Complete it like a failed read
> +	 * of its mirror, from the end I/O workqueue. The repair code then tries
> +	 * the next mirror. A direct call would nest once per mirror.
> +	 */
> +	if (bbio->bio.bi_pool == &btrfs_repair_bioset) {
> +		bbio->mirror_num = mirror_num;
> +		bbio->saved_iter = bbio->bio.bi_iter;
> +		bbio->bio.bi_status = status;
> +		INIT_WORK(&bbio->end_io_work, simple_end_io_work);
> +		queue_work(btrfs_end_io_wq(fs_info, bio), &bbio->end_io_work);
> +		return true;
> +	}
>   	btrfs_bio_end_io(bbio, status);
>   	/* Do not submit another chunk */
>   	return true;
> 
> base-commit: 65101fe10b3008186b813b628ee3a611b0e70ce6

