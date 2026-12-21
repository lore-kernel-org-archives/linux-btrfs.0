Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797845749;
	b=pJymN7f5kYogQgaXEGK73axUCyWnExfAU+0Bn9azICRKRLP+ofZZY/rv/s/vJo93HqqF
	 DBNxSUmvM0P+M1vBdZzEfA1+dDnj4TrksXKpv0WaHIxo7rgC1Z+KC9Xe8ejZl62IZpi0R
	 +dIXgGSmJjbQ/qea7dbuCxmLYQ2cjSFMLjomPgHogN/FQjLMTHL4GB6uivcI494Tmztco
	 P6A/eKXBsS52iVUcOUSFm1c0OTQMltU/Rp5+favqj1eQvIJK13LaYsN4sS/f0H5RwRQQk
	 Nwz+jh93VpRcv24nBpAZ5sizBHhWkEBRV4Wp1eZICFEnw5h+FJ/VpOdwq8lKC8Hk7YA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797845749;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=l9TrtZa4le04D/ry6rqByNITYxgE5V4HVYaSo6PM1eI=;
	b=U7t2geHzr42XM0t7ezCF9GEaf/CT2kjYce1459GAcArnb7gl8zvp4mumYgVUQzyj63KY
	 kMAZK6SKug9WX/AWz6mw9kuqnlC2IkvNXZ4AyRpocLW5JQ0h1brYmgNZv8aSSbflXL+YS
	 F5rTOSD+OWYjglHX7w+ehfpZR2PixTR7hSw+YCiJD4YrqfQSXpcJjx9C2/9Mc+bvCyzUw
	 RqZ0wDE+kQp593bL22f4LUClgFq25sQvdtV/PatmSpI6KUAYHXNoi5dbHqJo4nPu3buGr
	 nse7mTtxjpgSuzKTRUutVSEwv2Lb+aBpWtoLfwaT5J4X/q72TSYkMab9BAklKf1AK4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b="OgPCGmk/";
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41327606A332
	for <linux-btrfs@vger.kernel.org>; Mon, 21 Dec 2026 09:35:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41327606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=OgPCGmk/
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bd999df950so28370845e9.3
        for <linux-btrfs@vger.kernel.org>; Mon, 21 Dec 2026 01:35:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797845747; x=1798450547; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=l9TrtZa4le04D/ry6rqByNITYxgE5V4HVYaSo6PM1eI=;
        b=OgPCGmk/YlQ1/O0Yhp0S+Fmn/3Zjb6lA6xqDDsXkpncgHKnBL9iB7dGH2wT9Wi2+PN
         VCvZ0qOMqvWtvnvcJxVd1lFrs9gmUuUZF6raQjyNtJE2LcXySlD6VQPTJVDeNXm4+hnk
         Ps8tLbpSlBZ5KqsLHkWprmM6nQNcqqooPD1q/6jDHy5FCExwWTjJGRvoa9T+6Nxcrni/
         BTJR4P2YveJw5yluZcsP5knpWcfXir16e+3kIsemr1hLuKV0y4MmHq0EsPaNjQa0ajPk
         4bS/jFyaAJnTFzDuJMvd+HFgP1VwakwGAMxFkRmA2Y6b/YHhVfCJGUP+eSu+dKaQTWkr
         /bpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797845747; x=1798450547;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=l9TrtZa4le04D/ry6rqByNITYxgE5V4HVYaSo6PM1eI=;
        b=E3TYXRJARXUisuJ9G78jT/fy3yRoZX6N59wR63reG3hO67dAg1g62D8uPe0RdcDcGs
         +3Hna9glmyqpCIdjVlAlC+ItVoxLAbvFe7fxy2z0cGLq8zpnlV5EXUPSSljwzIlRgMCO
         PwIEKR8ogyCrSxrIuV1LnKdcDPzpJ7msY5d9kzXMPayrXWF4bnA6VAXNJhj94CWb1PbP
         1oXkiwdetd1WQ6Ysc5aiDQfN2ksX1VQmX6sFFTjY9fltz/CA+iHyb6MXaNCRbG9TQ+Fg
         84iUPR8rTaJggmfijIzcBdoQBfueCRenhCPg0sXSFUsnXmWJfmxNdabPSPAA2+2AM7Y9
         qbNg==
X-Forwarded-Encrypted: i=1; AL+hErFUnqvAimZ/6XxGy4oBk+i55Fx9mQhgNiXDlYFoQyrgClFsSYtheudsCRQexZw6GT506fbgZG47oCMThQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGAufekXrXFbUUz8HUVI/WPuHRDsoR/DoZxYgKe9EPwtLAe1jBN
	AzrRXmyHJIoePmblD+zVkUb5RwTzVEgflzBjD4mjV00bwuv6LiyLBPO8Z25rgzdv5ys=
X-Gm-Gg: AZFdTZcdae1ktpx4knBx/hFHCcirET8xHphhe+WrLwjxxYodHDfA7ZaSFcKSmQjfvk7
	GDw66cxJzcQ5PsStZa7Yr1BqEojbybR/fUwmFyJN1zeg7yen8p5VGeqIngx6gbY5g+NtxVU3FWy
	pqLT31lo3a7IM3IBtETC3T4VuDBHWlQdwMjaed2GKOqTg3I+bnQ/BEO6bYMpsKv3bRq+ToJV0oe
	A9I9sYXjvRc6v9ehQgY/GB/1Q3iCMV8f9Gb663mSQhCreysICJkiIVZ4MMSg+eJ6NV8R3eHVsD1
	/SKzbyCoKRV/b4nqsNamYMU7/EHyqIKI5CBw1aIklHtg8ZGBpIpnSkwntrDGkwwP08leOWailh4
	mVOSOA1LwlppAw/NQFIbmuLOAgXdlOcWOrRCwiPAl3w17SggHf07DlSFwZ5/yJlRe9rZ+421X2Q
	JJGkwE15iXu3vmeU+rF8ogGdqOnbdY/CdyubuyDFkjSDiap9I1BDMuZU51JNMQQjP1DFy5zXLyA
	sNc/yks+oFFYC8XVJvgsmT+2JPigHlYHfXl8IJhkPDGWPypu9Sr311ijVeq5kaGdTKeub88uwLv
	Ba/eSfjIz6WbdYQ1rTn+rJk1sCMadhUelfSdLU8RJDI=
X-Received: by 2002:a05:600c:6749:b0:4bd:c6db:18ab with SMTP id 5b1f17b1804b1-4bdc6db1bcfmr19071745e9.14.1797845747342;
        Mon, 21 Dec 2026 01:35:47 -0800 (PST)
Received: from [172.16.0.229] ([159.196.52.54])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9a6b22abesm12827222a91.8.2026.12.21.01.35.45
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 01:35:46 -0800 (PST)
Message-ID: <41923bc8-2a4e-43c6-8f9e-58e2f0877fcb@suse.com>
Date: Mon, 21 Dec 2026 20:05:42 +1030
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
Subject: Re: [PATCH] btrfs-progs: mkfs: add --keep-compressed option for
 --rootdir
To: socketpair@gmail.com, linux-btrfs@vger.kernel.org
Cc: David Sterba <dsterba@suse.com>
References: <20261221-mkfs-keep-compressed-v1-1-f7e107cc7fab@gmail.com>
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
In-Reply-To: <20261221-mkfs-keep-compressed-v1-1-f7e107cc7fab@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



在 2026/12/21 19:45, Mark Korenberg via B4 Relay 写道:
> From: Mark Korenberg <socketpair@gmail.com>
> 
> Currently, compressed extents of source files are read decompressed and
> then either written uncompressed or recompressed with --compress.
> 
> With --keep-compressed, if the source is on btrfs, read its compressed
> extents with BTRFS_IOC_ENCODED_READ and write them to the image as is,
> keeping their compression algorithm.  Other data is written as before,
> following --compress and --reflink.
> 
> Encoded reads require CAP_SYS_ADMIN; if one fails, mkfs fails.  LZO
> extents are kept only if the sector sizes match, since the LZO format
> depends on it.
> 
> The data backref offset now accounts for the file extent offset, which
> is non-zero for partially referenced source extents.
> 
> Signed-off-by: Mark Korenberg <socketpair@gmail.com>
> ---
> Tested as root with zstd, zlib and lzo compressed sources, with
> --compress, --reflink and -s 16k: btrfs check is clean and btrfs restore
> output matches the source.
> ---
>   Documentation/mkfs.btrfs.rst |   7 ++
>   mkfs/main.c                  |  16 +++--
>   mkfs/rootdir.c               | 168 ++++++++++++++++++++++++++++++++++++-------
>   mkfs/rootdir.h               |   3 +-
>   4 files changed, 163 insertions(+), 31 deletions(-)
> 
> diff --git a/Documentation/mkfs.btrfs.rst b/Documentation/mkfs.btrfs.rst
> index 43ed0ffa..96e85612 100644
> --- a/Documentation/mkfs.btrfs.rst
> +++ b/Documentation/mkfs.btrfs.rst
> @@ -248,6 +248,13 @@ OPTIONS
>           ioctl instead of copying the bytes. This requires the source files and
>           the final image to exist on the same filesystem.
>   
> +--keep-compressed
> +        When used with *--rootdir*, copy compressed extents of source files on
> +        btrfs as is, without decompressing and recompressing them, keeping
> +        their compression algorithm regardless of *--compress*. This uses the
> +        BTRFS_IOC_ENCODED_READ ioctl, which requires CAP_SYS_ADMIN and kernel
> +        5.18 or newer; mkfs fails if a compressed extent cannot be read.
> +
>   --shrink
>           Shrink the filesystem to its minimal size, only works with *--rootdir* option.
>   
> diff --git a/mkfs/main.c b/mkfs/main.c
> index 49b00996..bf2436be 100644
> --- a/mkfs/main.c
> +++ b/mkfs/main.c
> @@ -490,6 +490,7 @@ static const char * const mkfs_usage[] = {
>   	OPTLINE("", "- nodatacow - disable data CoW, implies nodatasum for regular files"),
>   	OPTLINE("", "- nodatasum - disable data checksum only"),
>   	OPTLINE("--reflink", "(with --rootdir) write file data by cloning ranges"),
> +	OPTLINE("--keep-compressed", "(with --rootdir) keep compressed extents of a btrfs source as is"),
>   	OPTLINE("--shrink", "(with --rootdir) shrink the filled filesystem to minimal size"),
>   	OPTLINE("-K, --nodiscard", "do not perform whole device TRIM"),
>   	OPTLINE("-f, --force", "force overwrite of existing filesystem"),
> @@ -1514,7 +1515,7 @@ int BOX_MAIN(mkfs)(int argc, char **argv)
>   	int close_ret;
>   	int i;
>   	bool ssd = false;
> -	bool shrink_rootdir = false, do_reflink = false;
> +	bool shrink_rootdir = false, do_reflink = false, keep_compressed = false;
>   	u64 source_dir_size = 0;
>   	u64 min_dev_size;
>   	u64 shrink_size;
> @@ -1567,6 +1568,7 @@ int BOX_MAIN(mkfs)(int argc, char **argv)
>   			GETOPT_VAL_INODE_FLAGS,
>   			GETOPT_VAL_COMPRESS,
>   			GETOPT_VAL_REFLINK,
> +			GETOPT_VAL_KEEP_COMPRESSED,
>   		};
>   		static const struct option long_options[] = {
>   			{ "byte-count", required_argument, NULL, 'b' },
> @@ -1597,6 +1599,8 @@ int BOX_MAIN(mkfs)(int argc, char **argv)
>   			{ "compress", required_argument, NULL,
>   				GETOPT_VAL_COMPRESS },
>   			{ "reflink", no_argument, NULL, GETOPT_VAL_REFLINK },
> +			{ "keep-compressed", no_argument, NULL,
> +				GETOPT_VAL_KEEP_COMPRESSED },
>   #if EXPERIMENTAL
>   			{ "param", required_argument, NULL, GETOPT_VAL_PARAM },
>   			{ "num-global-roots", required_argument, NULL, GETOPT_VAL_GLOBAL_ROOTS },
> @@ -1774,6 +1778,9 @@ int BOX_MAIN(mkfs)(int argc, char **argv)
>   			case GETOPT_VAL_REFLINK:
>   				do_reflink = true;
>   				break;
> +			case GETOPT_VAL_KEEP_COMPRESSED:
> +				keep_compressed = true;
> +				break;
>   			case GETOPT_VAL_HELP:
>   			default:
>   				usage(&mkfs_cmd, c != GETOPT_VAL_HELP);
> @@ -1811,8 +1818,9 @@ int BOX_MAIN(mkfs)(int argc, char **argv)
>   		ret = 1;
>   		goto error;
>   	}
> -	if (do_reflink && source_dir == NULL) {
> -		error("the option --reflink must be used with --rootdir");
> +	if ((do_reflink || keep_compressed) && source_dir == NULL) {
> +		error("the option %s must be used with --rootdir",
> +		      do_reflink ? "--reflink" : "--keep-compressed");
>   		ret = 1;
>   		goto error;
>   	}
> @@ -2498,7 +2506,7 @@ raid_groups:
>   		ret = btrfs_mkfs_fill_dir(trans, source_dir, root,
>   					  &subvols, &inode_flags_list,
>   					  compression, compression_level,
> -					  do_reflink);
> +					  do_reflink, keep_compressed);
>   		if (ret) {
>   			errno = -ret;
>   			error("error while filling filesystem: %m");
> diff --git a/mkfs/rootdir.c b/mkfs/rootdir.c
> index 47837ab0..20918191 100644
> --- a/mkfs/rootdir.c
> +++ b/mkfs/rootdir.c
> @@ -20,6 +20,10 @@
>   #include <sys/stat.h>
>   #include <sys/xattr.h>
>   #include <sys/ioctl.h>
> +#include <sys/statfs.h>
> +#include <linux/fiemap.h>
> +#include <linux/fs.h>
> +#include <linux/magic.h>
>   #include <dirent.h>
>   #include <unistd.h>
>   #include <fcntl.h>
> @@ -165,6 +169,7 @@ static bool g_do_reflink;
>   static int g_get_csums_supported = -1; /* -1 = unknown, 0 = no, 1 = yes */
>   static dev_t g_last_csums_dev;
>   static bool g_last_csums_dev_ok;
> +static bool g_keep_compressed;
>   
>   static inline struct inode_entry *rootdir_path_last(struct rootdir_path *path)
>   {
> @@ -495,7 +500,7 @@ static int insert_reserved_file_extent(struct btrfs_trans_handle *trans,
>   
>   	ret = btrfs_inc_extent_ref(trans, disk_bytenr, disk_num_bytes,
>   				   0, root->root_key.objectid, ino,
> -				   file_pos);
> +				   file_pos - btrfs_stack_file_extent_offset(stack_fi));
>   	if (ret)
>   		goto fail;
>   	ret = 0;
> @@ -831,6 +836,44 @@ static s32 read_from_source(const struct btrfs_fs_info *fs_info, const char *pat
>   	return length;
>   }
>   
> +/*
> + * Write @len bytes of compressed data from @buf to a new data extent and
> + * insert it at @file_pos, using the other file extent fields from @fi.
> + * @buf must have room for padding @len up to the sector size.
> + */
> +static int insert_compressed_extent(struct btrfs_trans_handle *trans,
> +				    struct btrfs_root *root,
> +				    struct btrfs_inode_item *btrfs_inode,
> +				    u64 objectid, u64 file_pos, char *buf,
> +				    u32 len, struct btrfs_file_extent_item *fi)
> +{
> +	struct btrfs_fs_info *fs_info = root->fs_info;
> +	const u32 blocksize = fs_info->sectorsize;
> +	const u32 to_write = round_up(len, blocksize);
> +	struct btrfs_key key;
> +	int ret;
> +
> +	memset(buf + len, 0, to_write - len);
> +	ret = btrfs_reserve_extent(trans, root, to_write, 0, 0, (u64)-1, &key, 1);
> +	if (ret < 0)
> +		return ret;
> +	ret = write_data_to_disk(fs_info, buf, key.objectid, to_write);
> +	if (ret < 0)
> +		return ret;
> +	for (unsigned int i = 0; i < to_write / blocksize; i++) {
> +		ret = btrfs_csum_file_block(trans, key.objectid + (i * blocksize),
> +				BTRFS_EXTENT_CSUM_OBJECTID, fs_info->csum_type,
> +				buf + (i * blocksize));
> +		if (ret)
> +			return ret;
> +	}
> +	btrfs_set_stack_file_extent_type(fi, BTRFS_FILE_EXTENT_REG);
> +	btrfs_set_stack_file_extent_disk_bytenr(fi, key.objectid);
> +	btrfs_set_stack_file_extent_disk_num_bytes(fi, to_write);
> +	return insert_reserved_file_extent(trans, root, objectid, btrfs_inode,
> +					   file_pos, fi);
> +}
> +
>   /*
>    * Return >0 for the number of bytes read from @source and submitted as
>    * compressed write.
> @@ -846,13 +889,11 @@ static int try_compressed_write(struct btrfs_trans_handle *trans,
>   {
>   	struct btrfs_fs_info *fs_info = root->fs_info;
>   	struct btrfs_file_extent_item stack_fi = { 0 };
> -	struct btrfs_key key;
>   	const u32 blocksize = fs_info->sectorsize;
>   	const bool first_sector = !(btrfs_stack_inode_flags(btrfs_inode) &
>   				    BTRFS_INODE_COMPRESS);
>   	u64 inode_flags = btrfs_stack_inode_flags(btrfs_inode);
>   	u64 sb_flags = btrfs_super_incompat_flags(fs_info->super_copy);
> -	u32 to_write;
>   	ssize_t comp_ret;
>   	int ret;
>   
> @@ -893,40 +934,106 @@ static int try_compressed_write(struct btrfs_trans_handle *trans,
>   	if (comp_ret < 0)
>   		return comp_ret;
>   
> -	to_write = round_up(comp_ret, blocksize);
> -	memset(source->comp_buf + comp_ret, 0, to_write - comp_ret);
>   	inode_flags |= BTRFS_INODE_COMPRESS;
>   	btrfs_set_stack_inode_flags(btrfs_inode, inode_flags);
>   	btrfs_set_super_incompat_flags(fs_info->super_copy, sb_flags);
>   
> -	ret = btrfs_reserve_extent(trans, root, to_write, 0, 0, (u64)-1, &key, 1);
> -	if (ret < 0)
> -		return ret;
> -	ret = write_data_to_disk(fs_info, source->comp_buf, key.objectid, to_write);
> -	if (ret < 0)
> -		return ret;
> -	for (unsigned int i = 0; i < to_write / blocksize; i++) {
> -		ret = btrfs_csum_file_block(trans, key.objectid + (i * blocksize),
> -				BTRFS_EXTENT_CSUM_OBJECTID,
> -				root->fs_info->csum_type,
> -				source->comp_buf + (i * blocksize));
> -		if (ret)
> -			return ret;
> -	}
> -	btrfs_set_stack_file_extent_type(&stack_fi, BTRFS_FILE_EXTENT_REG);
> -	btrfs_set_stack_file_extent_disk_bytenr(&stack_fi, key.objectid);
> -	btrfs_set_stack_file_extent_disk_num_bytes(&stack_fi, to_write);
>   	btrfs_set_stack_file_extent_num_bytes(&stack_fi, round_up(length, blocksize));
>   	btrfs_set_stack_file_extent_ram_bytes(&stack_fi, round_up(length, blocksize));
>   	btrfs_set_stack_file_extent_compression(&stack_fi, g_compression);
> -
> -	ret = insert_reserved_file_extent(trans, root, objectid, btrfs_inode,
> -					  filepos, &stack_fi);
> +	ret = insert_compressed_extent(trans, root, btrfs_inode, objectid, filepos,
> +				       source->comp_buf, comp_ret, &stack_fi);
>   	if (ret < 0)
>   		return ret;
>   	return length;
>   }
>   
> +/*
> + * Copy the compressed extent at @file_pos of a btrfs source as is, using
> + * BTRFS_IOC_ENCODED_READ.  Return the number of file bytes it covers, 0 if
> + * the range up to @next must be copied the normal way, or <0 on error.
> + * @next is cut at the end of an uncompressed source extent, so that a
> + * following compressed extent is not copied decompressed.
> + */
> +static int try_encoded_copy(struct btrfs_trans_handle *trans,
> +			    struct btrfs_root *root,
> +			    struct btrfs_inode_item *btrfs_inode,
> +			    u64 objectid,
> +			    const struct source_descriptor *source,
> +			    u64 file_pos, off_t *next)
> +{
> +	struct btrfs_fs_info *fs_info = root->fs_info;
> +	const u32 blocksize = fs_info->sectorsize;
> +	u64 sb_flags = btrfs_super_incompat_flags(fs_info->super_copy);
> +	struct {
> +		struct fiemap fm;
> +		struct fiemap_extent fe;
> +	} map = { .fm = { .fm_start = file_pos, .fm_length = 1,
> +			  .fm_flags = FIEMAP_FLAG_SYNC, .fm_extent_count = 1 } };
> +	struct iovec iov = { source->buf, BTRFS_MAX_COMPRESSED };
> +	struct btrfs_ioctl_encoded_io_args args = {
> +		.iov = &iov, .iovcnt = 1, .offset = file_pos };
> +	struct btrfs_file_extent_item fi = { 0 };
> +	struct statfs stfs;
> +	ssize_t len;
> +	u8 type;
> +	int ret;
> +
> +	if (ioctl(source->fd, FS_IOC_FIEMAP, &map) < 0)
> +		return 0;
> +	if (!(map.fe.fe_flags & FIEMAP_EXTENT_ENCODED)) {
> +		u64 end = round_down(map.fe.fe_logical + map.fe.fe_length,
> +				     blocksize);
> +
> +		if (end > file_pos && end < *next)
> +			*next = end;
> +		return 0;
> +	}
> +	if (fstatfs(source->fd, &stfs) < 0 || stfs.f_type != BTRFS_SUPER_MAGIC)
> +		return 0;
> +
> +	len = ioctl(source->fd, BTRFS_IOC_ENCODED_READ, &args);
> +	if (len < 0) {
> +		ret = -errno;
> +		error("cannot read compressed extent of %s: %m%s", source->path_name,
> +		      ret == -EPERM ? " (CAP_SYS_ADMIN is required)" : "");
> +		return ret;
> +	}
> +
> +	switch (args.compression) {
> +	case BTRFS_ENCODED_IO_COMPRESSION_ZLIB:
> +		type = BTRFS_COMPRESS_ZLIB;
> +		break;
> +	case BTRFS_ENCODED_IO_COMPRESSION_ZSTD:
> +		type = BTRFS_COMPRESS_ZSTD;
> +		sb_flags |= BTRFS_FEATURE_INCOMPAT_COMPRESS_ZSTD;
> +		break;
> +	case BTRFS_ENCODED_IO_COMPRESSION_LZO_4K ... BTRFS_ENCODED_IO_COMPRESSION_LZO_64K:
> +		/* The LZO format depends on the sector size. */
> +		if (SZ_4K << (args.compression - BTRFS_ENCODED_IO_COMPRESSION_LZO_4K) !=
> +		    blocksize)
> +			return 0;
> +		type = BTRFS_COMPRESS_LZO;
> +		sb_flags |= BTRFS_FEATURE_INCOMPAT_COMPRESS_LZO;
> +		break;
> +	default:
> +		return 0;
> +	}
> +	/* Our sector size may be larger than the source one. */
> +	if (!IS_ALIGNED(args.unencoded_offset | args.unencoded_len, blocksize) ||
> +	    (!IS_ALIGNED(args.len, blocksize) && file_pos + args.len < source->size))

You need to check if the blocksize match exactly, not just alignmented.

And this brings another problem, you have no idea if the source file is 
on the same btrfs, so you need to check the reported fs block size 
everytime.

I'm not 100% sure if zstd/zlib can accept compressed data from other 
block size.


I'm also not particular happy when more and more "optimization" is 
introduced for this. Especially for the extra offset inside a compressed 
extent.

Futhermore this is not guranteed to be a win, e.g. you can have a single 
4K block pointing to part of a compressed extent.
Then you have to read out the full compressed extent, which can be 
larger than 4K.

So overall, I tend to reject this one, unless you have a very strong 
argument.

> +		return 0;
> +
> +	btrfs_set_super_incompat_flags(fs_info->super_copy, sb_flags);
> +	btrfs_set_stack_file_extent_offset(&fi, args.unencoded_offset);
> +	btrfs_set_stack_file_extent_num_bytes(&fi, round_up(args.len, blocksize));
> +	btrfs_set_stack_file_extent_ram_bytes(&fi, args.unencoded_len);
> +	btrfs_set_stack_file_extent_compression(&fi, type);
> +	ret = insert_compressed_extent(trans, root, btrfs_inode, objectid,
> +				       file_pos, source->buf, len, &fi);
> +	return ret < 0 ? ret : args.len;
> +}
> +
>   static int add_file_item_extent(struct btrfs_trans_handle *trans,
>   				struct btrfs_root *root,
>   				struct btrfs_inode_item *btrfs_inode,
> @@ -988,6 +1095,13 @@ static int add_file_item_extent(struct btrfs_trans_handle *trans,
>   	if (next == (off_t)-1 || !IS_ALIGNED(next, sectorsize) || next > source->size)
>   		next = source->size;
>   
> +	if (g_keep_compressed && datasum) {
> +		ret = try_encoded_copy(trans, root, btrfs_inode, objectid,
> +				       source, file_pos, &next);
> +		if (ret)
> +			return ret;
> +	}
> +
>   	if (do_comp && next - file_pos > sectorsize) {
>   		ret = try_compressed_write(trans, root, btrfs_inode, objectid,
>   					   source, file_pos, next - file_pos);
> @@ -2159,7 +2273,8 @@ int btrfs_mkfs_fill_dir(struct btrfs_trans_handle *trans, const char *source_dir
>   			struct btrfs_root *root, struct list_head *subvols,
>   			struct list_head *inode_flags_list,
>   			enum btrfs_compression_type compression,
> -			unsigned int compression_level, bool do_reflink)
> +			unsigned int compression_level, bool do_reflink,
> +			bool keep_compressed)
>   {
>   	int ret;
>   	struct stat root_st;
> @@ -2208,6 +2323,7 @@ int btrfs_mkfs_fill_dir(struct btrfs_trans_handle *trans, const char *source_dir
>   	g_compression = compression;
>   	g_compression_level = compression_level;
>   	g_do_reflink = do_reflink;
> +	g_keep_compressed = keep_compressed;
>   	INIT_LIST_HEAD(&current_path.inode_list);
>   
>   	/*
> diff --git a/mkfs/rootdir.h b/mkfs/rootdir.h
> index 00c6c41f..9a21bd48 100644
> --- a/mkfs/rootdir.h
> +++ b/mkfs/rootdir.h
> @@ -69,7 +69,8 @@ int btrfs_mkfs_fill_dir(struct btrfs_trans_handle *trans, const char *source_dir
>   			struct btrfs_root *root, struct list_head *subvols,
>   			struct list_head *inode_flags_list,
>   			enum btrfs_compression_type compression,
> -			unsigned int compression_level, bool do_reflink);
> +			unsigned int compression_level, bool do_reflink,
> +			bool keep_compressed);
>   u64 btrfs_mkfs_size_dir(const char *dir_name, u32 sectorsize, u64 min_dev_size,
>   			u64 meta_profile, u64 data_profile);
>   int btrfs_mkfs_shrink_fs(struct btrfs_fs_info *fs_info, u64 *new_size_ret,
> 
> ---
> base-commit: 6555b613c0daa20a860acfb7c9d65a935b05504c
> change-id: 20261221-mkfs-keep-compressed-d37533479be8
> 
> Best regards,

