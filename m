Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797498698;
	b=eq4gBnHL9lqdZJQwzZ3PjdfVaOfCXsvE5jzfV+G8RRv5cRFN/UdTqbZ/p3Ks67vy6mTX
	 dYQQOTpOQOtuNGH0L5LYFttLb7FT+GklgquDtDmNldV31RDrYHJFlYTi6xTu2OEpZ7CX3
	 mnIrZxX3g9DnHDbHT2vJQ2vD8mAyw6fMB5iUB1wvJ/bzbYiWU0cglGPPJWkaKuQpiduTD
	 7Dterv69wpsyb3fGGMQe6u2ORoTKgL/iliFOipQh3gwmJ6cb99AR2R8YHAmtqlcgzXPM3
	 Spf8QNmJjCIx7M5obu2nuf4wZf2HCxVubBaBGbHkdzx9LFhF02WkdddJfCkEvyA9yHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797498698;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:Autocrypt:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=FFTp3Jm191OvizcRzSJkL3Qmxqx9OAS4T6pDs2F/eCo=;
	b=a0QeC+c08RDdoXN8wPe7cYmi9qQDL29tCkmAnHMIU+WK3QHp5wn1HzAlBZ380XEGKUDq
	 71wzZnzvIwm4287edRe5sJwwALVKeu1E4mAqRduwdkwXVztnXfktDrFqIfFAa91Z7k8Gr
	 PoekUZq+tb9QCaCvHfwKY8ZaVQLQQmkTUUa3+1ooH9uXLtkLlS0N02T3G9qJt8D5SQOPp
	 UkzFGsOUIYCuubPd0GIh7QDGrK37cFXGBAMj00dwJ3Gx0vuw1OVXd++F9qY4ta2p0JoO1
	 grmkWcGXbcK5pv3qQ1/03iRsMzbutrjHOtOCBkpIDSe6+auMgKXdGtGt7g8+tKgX3cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=MDNO5sJP;
	arc=none smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB051606A329
	for <linux-btrfs@vger.kernel.org>; Thu, 17 Dec 2026 09:11:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB051606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=MDNO5sJP
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6c2a323e1cbso1552570a12.1
        for <linux-btrfs@vger.kernel.org>; Thu, 17 Dec 2026 01:11:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797498695; x=1798103495; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FFTp3Jm191OvizcRzSJkL3Qmxqx9OAS4T6pDs2F/eCo=;
        b=MDNO5sJPHJrYB3LaeIysjvbkuq/XFfqB9YrS8VFf6g54rsOKJDKt6Zb9Hhi6MNAe8a
         BtiFjo5/IdccAMuPeEPVtqC+bm4SCf4UJ+Y5qWZUAFyax4o6wjOrUyVLXFTpzY/B3wqn
         d1GJWZasTTSZfgYZPo77bavNaT+Y5A9E3CUnbNZmwQq4tHrlWSAIoWTkVsZyfk1oKGe8
         Sd9WvjWV2ZkXhpBTLihEBhN2gaRjGNNhB7e3sxyKPhh5RUCc9F1VRZUlaBcVGLVda2hw
         nbRnPyFUE4I+4rGZVuZpVvThy8QTSTT6Nf95SVfUDvdUaalfZsJVA+DHgZK6oq+Ta6lr
         +i4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797498695; x=1798103495;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FFTp3Jm191OvizcRzSJkL3Qmxqx9OAS4T6pDs2F/eCo=;
        b=wMt+XIbCDvYXVY7puA1WIw4M+c51fydms02g1zHetYQejCDxHqKbFqbX+9g0EPRvo5
         VQhMQVUbWHMN7opM/xagwjF+UMeb9K2wvQJM1nBkXOIaqSLE0SH3f840TWKGsZh4QzMK
         SEVVvSjQgRSnBhTs1l1ZxXOTIIbDEv0Es8eQMANCMxwirsmpkbxdxgagSpIXkx8WhpF6
         Sn9S1+47wKOSR8ZoN7AwOqHcbmVpc7peD5bGWjaNMQ+5wsohdw1Oz65TV10WTIbSPRxD
         4MQ4puIDNMMNPnaPewqt5p4LZiMavAR1gyL7QI8QBMOIGEayJOb8FpGTHSIchZW9ECXV
         zbvw==
X-Gm-Message-State: AB4q+uHbm56K8d8CGLNTPfZ6sbbMWXfWtTqVi1CLVV6NHkfR0+MVAnXV
	YP2mAUy9PQKkDRZBcKB08M8S4jL7dkrbtRWujrk2C8hxcv8JDZeGDF8NU/F9FK2J/Y8=
X-Gm-Gg: AZFdTZd0rcG+RjSGH7ZgBOa3OaAcD9YeML+klk27BOj0N7YsvyEfQuygdI9G3gFQvs2
	ECzZQUozCey/VrZMH+mr89Cn7rWYazeG/S5QZjqmZHcpN0xOoCrTEbW6/qFVuezSO3CFNRurAt0
	Bmob5q1/syPscA8I1XbC/RVlkYtttlGe9JI66XKnZv53/bhjDUFiTz6Qh2/CoRha9Fot5wSTY0N
	2lpOQxN3DdIrfT/GlKBTVL7PXJohmCzULUvLOyFZ2CnKv39vK7XRUn2yZQKW51J9uU2XPgJTuI3
	h/9gORrv+tW8C49NbHS6yNvtjmG+CiXe9m4w6N7Ah/ctDQN3WWNv0Wh7MDLS0Chp5yi/R4v+KMF
	sUHsgDmuv77/lCR0Q+okmX24Ok5aqJ40Uc76SSNjYafq2qqGVOnBOXzUppAnzRieFLzEo+XF6hl
	pKHiqzWO6eRd+BuoTEZB2D83FLcEHIXKsisEuAl5hELFtuRJr7jIlZbCUQ87HPnJzd4int9PD72
	gQPHdKi5qnCqiYqPv50avFDiGiWy4O4yiBQWTW4G5Sb1pBZ5DGvXiNaGTGZZf7JGtdYXaYiosOc
	kCUIBtiQepVnV1b7392haRGf54wmDOCXJk2bwAHLeLY=
X-Received: by 2002:a17:907:6095:b0:c52:5185:e6eb with SMTP id a640c23a62f3a-c5690fbf610mr196240466b.4.1797498695067;
        Thu, 17 Dec 2026 01:11:35 -0800 (PST)
Received: from [172.16.0.229] ([159.196.52.54])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a0b9a42sm7405563b3a.34.2026.12.17.01.11.31
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 01:11:33 -0800 (PST)
Message-ID: <bb7b91b3-f60c-4f78-8591-faf04ffc6dbe@suse.com>
Date: Thu, 17 Dec 2026 19:41:29 +1030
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
Subject: Re: [PATCH] btrfs: tree-checker: reject non-dir inode sizes above
 S64_MAX
To: Jingbo Fan <fanjingbo1@gmail.com>, David Sterba <dsterba@suse.com>,
 Chris Mason <mason@kernel.org>
Cc: linux-btrfs@vger.kernel.org, stable@vger.kernel.org
References: <20261217085020.68640-1-fanjingbo1@gmail.com>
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
In-Reply-To: <20261217085020.68640-1-fanjingbo1@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



在 2026/12/17 19:20, Jingbo Fan 写道:
> check_inode_item() currently skips all validation of the on-disk
> btrfs_inode_item::size field.  Because VFS represents inode->i_size
> as a signed 64-bit loff_t, any non-directory inode item whose unsigned
> 64-bit on-disk size exceeds S64_MAX becomes negative when loaded by
> btrfs_read_locked_inode().
> 
> For a regular file, this directly breaks the buffered write path:
> during a buffered write, btrfs_dirty_folio() compares the unsigned
> u64 end position with the signed loff_t i_size, converting the negative
> i_size to a large unsigned value so i_size is not updated.  A subsequent
> call to pagecache_isize_extended() then triggers its signed
> WARN_ON(to > inode->i_size):
> 
>    WARNING: mm/truncate.c:902 at pagecache_isize_extended+0x248/0x3b0
>    Call Trace:
>     btrfs_buffered_write+0xf82/0x15f0
>     btrfs_do_write_iter+0x6c2/0x8d0
>     btrfs_file_write_iter+0x28/0x30
>     vfs_write+0x610/0xee0
> 
> More generally, no non-directory inode should carry an on-disk size
> that cannot be represented in a nonnegative loff_t.  Reject such inode
> items in check_inode_item() with -EUCLEAN while continuing to exempt
> directories so legacy filesystems with historical directory i_size
> accounting errors remain mountable.
> 
> Tested on v7.4-rc7+ by flipping bit 63 of a regular file's inode size
> in a freshly created mkfs.btrfs image and recalculating the leaf
> CRC32C checksum so metadata csum validation passes: unpatched kernels
> reproduce the pagecache_isize_extended() WARNING (3/3), while the
> patched kernel rejects the corrupt leaf at read time:
> 
>    BTRFS critical (device vda): corrupt leaf: root=5 block=5242880
>      slot=4 ino=257, invalid inode size: has 9223372036854775820
>      expect [0, 9223372036854775807]
> 
> A matching legacy directory underflow image (0xfffffffffffffff0)
> continues to mount cleanly, and all CONFIG_BTRFS_FS_RUN_SANITY_TESTS=y
> selftests pass.
> 
> Fixes: 496245cac57e ("btrfs: tree-checker: Verify inode item")

Nope, you are adding a new validation, not fixing a bug.

Or every inode item related new checks will be a bug fix to the 
introducing one.

Remove the fixes tag.

Otherwise looks good to me.

> Cc: stable@vger.kernel.org
> Signed-off-by: Jingbo Fan <fanjingbo1@gmail.com>
> ---
>   fs/btrfs/tree-checker.c | 16 +++++++++++-----
>   1 file changed, 11 insertions(+), 5 deletions(-)
> 
> diff --git a/fs/btrfs/tree-checker.c b/fs/btrfs/tree-checker.c
> index a2aa4013e..70b3fe31d 100644
> --- a/fs/btrfs/tree-checker.c
> +++ b/fs/btrfs/tree-checker.c
> @@ -1287,11 +1287,6 @@ static int check_inode_item(struct extent_buffer *leaf,
>   		return -EUCLEAN;
>   	}
>   
> -	/*
> -	 * For size and nbytes it's better not to be too strict, as for dir
> -	 * item its size/nbytes can easily get wrong, but doesn't affect
> -	 * anything in the fs. So here we skip the check.
> -	 */
>   	mode = btrfs_inode_mode(leaf, iitem);
>   	if (unlikely(mode & ~valid_mask)) {
>   		inode_item_err(leaf, slot,
> @@ -1319,6 +1314,17 @@ static int check_inode_item(struct extent_buffer *leaf,
>   			btrfs_inode_nlink(leaf, iitem));
>   		return -EUCLEAN;
>   	}
> +	/*
> +	 * The on-disk size must fit in a signed loff_t.  Skip directories
> +	 * as their size accounting may be incorrect on older filesystems.
> +	 * Leave nbytes unchecked for the same compatibility reasons.
> +	 */
> +	if (unlikely(!S_ISDIR(mode) && btrfs_inode_size(leaf, iitem) > S64_MAX)) {
> +		inode_item_err(leaf, slot,
> +			       "invalid inode size: has %llu expect [0, %lld]",
> +			       btrfs_inode_size(leaf, iitem), S64_MAX);
> +		return -EUCLEAN;
> +	}
>   	btrfs_inode_split_flags(btrfs_inode_flags(leaf, iitem), &flags, &ro_flags);
>   	if (unlikely(flags & ~BTRFS_INODE_FLAG_MASK)) {
>   		inode_item_err(leaf, slot,

