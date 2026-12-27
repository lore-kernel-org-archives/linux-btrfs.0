Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798382589;
	b=LIIbmSa+BcD7C1taD5jZOLxO1j6J6GY4U1z/a00DtgK9/H5BX74/6cNGgRKWZ6oJ/oXZ
	 E3eBety19tOhcNbN/Xg7+kL/wDC4WR/2WuxTf+TnZOddc/YoY4OOulKdYxmhFTfzQZAxP
	 u8HY+5APvacXziN4QINQ4oe5Pzp+ji1exuMglHe0OuwhtYWh71bK/1zOwTGXXl/OxJRp4
	 vDhkQSIRFsuxo9Y2ka9pRUYFRO0rLauJoZm4a1+G0kVKF1w5es8N4L9HCeA7W5+E99FCq
	 u6x8ixGj2X5FNEKpP4Xet1RBBghutfY17Amcpg5u8Nk9AQSDznYQIcfwCu29bivS+Gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798382589;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+OuX4zex8B/+urs1io+VqQRXS/KcsAHM8TL78IuK9TE=;
	b=QTpECkC+Nj97cEtm3solyzSBNp/uF9jGvVWZXQ4bGcp0l1S9LD9JShXxbw9Z4bcT03W+
	 vo3GkKGFTYQcvjD1FMbDbkTBtiPAh6mfz7jvsUxlfxTR8Pzd85owUP5josc2RBMqfMxVw
	 DwnCpf8wsZOBSZNs6XhIZDsQY9orDq2i/mozG4G0yE4WmzDMYwHoozUY26dbOv1Cf9q65
	 CY5XN57JLfOiCHoLZAyYJ1+qI1bSCYmfwwaqMgu+I320JgjT1flzENh9TSqAFznu7/rCM
	 k+Pfs08EXzFyskMur/+Ygheu7EUx3zikvp+KKiwFZ2uEk/3Y8LlH3Y37wJWJj9ZmYCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="vRcUE8/Z";
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E67BA606A331
	for <linux-btrfs@vger.kernel.org>; Sun, 27 Dec 2026 14:43:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E67BA606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vRcUE8/Z
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bdbf05de88so33195125e9.2
        for <linux-btrfs@vger.kernel.org>; Sun, 27 Dec 2026 06:43:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798382587; x=1798987387; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+OuX4zex8B/+urs1io+VqQRXS/KcsAHM8TL78IuK9TE=;
        b=vRcUE8/Z3sk95FG52uKmjoTf9113D9YbUhVudey+PV4ZHAUsNzfa2FXEVY+aCkZaOm
         uy8DZoHxbQx4zgz8VdPFVdN4VQH1VT301IOwADOSZ9Qzbu9OyS3BnCFtskToKqYbk93g
         3tBc+qcxDflwc5HmREb6miV5RzZjJhBZvoZQP5qckiL/fO/Ds2giF4PvkjgHoW9XWI8U
         IFkEFrFfw5ptdHPVw+RlAo5faTBvf3OvUyBc9Vdb/R7zBaELPRt4vQOJCKj7+sGILpjo
         EwRo9GabgPVfVZziz2PkPbHyvhUdgrOGoP6u0VzQCPzyxx3gS1DueWrOI44eMH3L9ZTU
         quOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798382587; x=1798987387;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+OuX4zex8B/+urs1io+VqQRXS/KcsAHM8TL78IuK9TE=;
        b=vTiqfdMP6FZEoWZh2+hKJPmhRQ9v2rFz9iK1RhujT19nRrpkv1DZwxYmJBJJtB/fpD
         39OQsoAbojXlC2CQzyfv1P70Mn1M2TVxfj+GO5//+HMrp19UZysyOXQ0RaZuHy5k5um8
         OjfF8+t6T1HT+XMzdLPt+IMGocSgubZG7+i3ZUKvPTI/4PQS+J+DeLgxgP4DZdFOPR/D
         kF9mI6/GBhSKh99wfgXbkF4l6SqdAKJVLP29MXcVNYSHfBNJPhhu++1CLWfPeTSjm0P7
         FmMzt6EIr7L5Xjkn5O+Z+0mn3/BZXUs0sj6XVn09FzlGyaO+eChDSKy21OrA8a0q+7rm
         ibGQ==
X-Gm-Message-State: AB4q+uFOi1FuE5yzXOo/Ys6cQZZKllh70pu+dfCQzWCLyDh0pfXhVsFc
	7umYjtoUsrkL8UppspMh9fwOEWB1hoNBLN5T/0hlCJz20ZiyBi5cRJ/3
X-Gm-Gg: AZFdTZcZX2H69m7CNH1enybTmyhzCE1PnHg5GFFKkvHHOL1CLbDA/Ce8mBIJh+lU71R
	4gUbh7y9hperWkXjOVB4Ls5uTWsk/SdJzSyY64PdDIm1z2aN4CBNTeBdiCxagxQLjovVa/n7n9q
	1Le6qqCAcbldyMK7zaq9dyTEtEqMRS3gDzMnLC6ox9ZD2bEmCtnSfjW1U2dWS69gfGzEAX8WMZs
	eujT+9e+tt3AMzKplp22lWE7lBRsxM8ZKQkhoXe7f7ljgEvAwFVQ9uYddEmwmzhNDlQE8WAxVC9
	JXitEe3jiMSjh+0SOLW5bMGA9Hxc0dmy8MTmmZcgJ5CGyaBHZlxsm5CgvypBXdMeaZIhhBgFsin
	IhMBnfxh0TV3co3aFZGxKMilicXPicMMDB14lvn5T7wUBCkA2YRLBauYmEY95omtqjtqNuUjsmN
	o4pvOTOPTI5IgEx1ryQ9qRl0OA4gxoISsWrgkahy/k03NGSFjapJ/+a4qd2SydXqrcBIyBuN6nO
	UmHyarX6knDMG60/VFgtbJZQGHe/R6JjPxe036k8oCuwFXfF7vJE3W0bXmztQM7hUvsOBF/fE7B
	tczTg5bAyu+yLRDM9Nx3pprQfGMkJ2OiGu685LaeSLGz5AomqIYx6v6AdFSboPxlOTO4mDeMKDI
	mJJx/dYsTQQS9NxsC0Z3iaoNW0QYYOxHaesaS1T5lfg==
X-Received: by 2002:a05:600c:3ba6:b0:4bd:c0f3:c058 with SMTP id 5b1f17b1804b1-4bdcf8a3aa7mr259251645e9.18.1798382587055;
        Sun, 27 Dec 2026 06:43:07 -0800 (PST)
Received: from Arbeitszimmer ([2001:9e8:db03:7f00:7b7f:4296:1316:98c7])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdc8598d1fsm295215105e9.4.2026.12.27.06.43.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 06:43:06 -0800 (PST)
From: Christoph Berliner <caberliner@gmail.com>
To: Qu Wenruo <wqu@suse.com>
Cc: linux-btrfs@vger.kernel.org
Subject: Re: [PATCH 3/3] btrfs: dev-replace: commit the canceled state before wiping the target device
Date: Sun, 27 Dec 2026 15:43:05 +0100
Message-ID: <20261227144305.1099945-1-caberliner@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <2aea43e5ab371e941bc4c489536a44399f73885a.1797832239.git.wqu@suse.com>
References: <2aea43e5ab371e941bc4c489536a44399f73885a.1797832239.git.wqu@suse.com>
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Qu,

> - Only wiping the target if the commit succeeded
>   The target device is closed and freed in both cases. If the commit
>   failed, mark the fs as error; the on-disk replace item still shows
>   STARTED with an intact target, so the next mount resumes the replace.

I tested the three patches on for-next (bd31419c44f2) in a VM, with raid1 and
raid5 data. After a canceled replace, or one that failed with ENOSPC, the fs
can be mounted again without degraded, also if nothing else was committed
before the unmount or a power loss. Without the patches that mount fails. The
same is true if the first commit in btrfs_dev_replace_finishing() fails.

But I think this patch needs the following one first:
  btrfs: dev-replace: only advance the cursor after a complete chunk
  https://lore.kernel.org/linux-btrfs/20261223080100.362002-1-caberliner@gmail.com/

When the replace is canceled in the middle of a chunk,
scrub_enumerate_chunks() still sets cursor_left to the end of that chunk, and
the first commit in btrfs_dev_replace_finishing() writes it to the replace
item. If the commit of the CANCELED state then fails, the next mount resumes
the replace behind that chunk. It finishes with 0 errors, but the rest of the
chunk is missing on the new device.

I made all devices of the fs fail their writes after the first commit. With
only the three patches, data was missing on the new device in every run. With
the cursor patch applied as well, it was complete.

Thanks,
Christoph
